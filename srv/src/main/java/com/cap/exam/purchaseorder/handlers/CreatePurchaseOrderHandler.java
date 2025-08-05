package com.cap.exam.purchaseorder.handlers;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.sap.cds.ql.Select;
import com.sap.cds.ql.cqn.CqnSelect;
import com.sap.cds.services.cds.CqnService;
import com.sap.cds.services.draft.DraftNewEventContext;
import com.sap.cds.services.draft.DraftReadEventContext;
import com.sap.cds.services.draft.DraftService;
import com.sap.cds.services.handler.EventHandler;
import com.sap.cds.services.handler.annotations.After;
import com.sap.cds.services.handler.annotations.Before;
import com.sap.cds.services.handler.annotations.ServiceName;
import com.sap.cds.services.persistence.PersistenceService;

import cds.gen.mainservice.Materials;
import cds.gen.mainservice.Materials_;
import cds.gen.mainservice.OrderItems;
import cds.gen.mainservice.OrderItems_;
import cds.gen.mainservice.Orders;
import cds.gen.mainservice.Orders_;

@Component
@ServiceName("MainService")
public class CreatePurchaseOrderHandler implements EventHandler {

    @Autowired
    PersistenceService db;

    @Autowired
    DraftService draftdb;

    /*
     * Get latest order number for Purchase Order with the format 45<bunch of zeros><index>
     */
    public String getLatestOrderNumber(){
        java.util.concurrent.atomic.AtomicInteger largestIndex = new java.util.concurrent.atomic.AtomicInteger(0);
        List<Orders> allOrders = db.run(Select.from(Orders_.CDS_NAME)).listOf(Orders.class);
        List<Orders> allDraftOrders = draftdb.run(Select.from(Orders_.CDS_NAME)).listOf(Orders.class);
        if(allOrders.isEmpty() && allDraftOrders.isEmpty()) return "4500000001";
        allOrders.addAll(allDraftOrders);
        allOrders.forEach(order -> {
            int getIndex = Integer.parseInt(order.getOrderNumber().substring(2));
            if(getIndex > largestIndex.get()) largestIndex.set(getIndex);
        });
        largestIndex.incrementAndGet();
        String finalResult = String.format("%010d", largestIndex.get());
        finalResult = finalResult.replaceFirst("00", "45");
        return finalResult;
    }

    /*
     * Get latest order item number in multiples of 10
     */
    public int getLatestOrderNumberItem(String orderNumber){
        CqnSelect selectOrder = Select.from(Orders_.CDS_NAME).where(t->t.get("OrderNumber").eq(orderNumber));
        // Find the Order, regardless if it is in draft or in active database
        List<Orders> resultFromDb = db.run(selectOrder).listOf(Orders.class);
        List<Orders> resultFromDraft = draftdb.run(selectOrder).listOf(Orders.class);
        resultFromDb.addAll(resultFromDraft);
        Orders selectedOrder = resultFromDb.get(0);
        // Count all of the order items generated in draft and active database
        CqnSelect selectOrderItems = Select.from(OrderItems_.CDS_NAME).where(t->t.get("OrderNumber").eq(selectedOrder));
        List<OrderItems> itemsInDb = db.run(selectOrderItems).listOf(OrderItems.class);
        List<OrderItems> itemsInDraft = draftdb.run(selectOrderItems).listOf(OrderItems.class);
        itemsInDb.addAll(itemsInDraft);
        if(itemsInDb.isEmpty()) return 10;
        return (itemsInDb.size() + 1) * 10;
    }

    String currentOrderID;

    /*
     * Read draft entities. If the user is in the list report, the order should have more than
     * one Orders. If the user is in the object page, the order should only be one.
     */
    @After(event = DraftService.EVENT_DRAFT_READ, entity = Orders_.CDS_NAME)
    public void readDraft(DraftReadEventContext context, List<Orders> order){
        if(order.size() == 1) currentOrderID = order.get(0).getOrderNumber();
    }

    @After(event = DraftService.EVENT_DRAFT_READ, entity = OrderItems_.CDS_NAME)
    public void readDraftItem(List<OrderItems> items){
        // Reset the List
        OrderItemNumbers.clear();
        for(OrderItems item : items) OrderItemNumbers.add(item.getOrderItemNumber());
    }

    List<Integer> OrderItemNumbers = new ArrayList<>();

    @Before(event = DraftService.EVENT_DRAFT_NEW, entity = Orders_.CDS_NAME)
    public void beforeCreateOrder(DraftNewEventContext context, Orders order){
        order.setOrderNumber(getLatestOrderNumber());
        order.setCreatedDate(LocalDate.now());
    }

    @Before(event = CqnService.EVENT_CREATE, entity = Orders_.CDS_NAME)
    public void validateOrder(List<Orders> orders){
        for (Orders order : orders){
            order.setOrderNumber(currentOrderID);
            order.setCreatedDate(LocalDate.now());
            validateOrderItems(order.getOrderItem());
        }
    }

    @Before(event = DraftService.EVENT_DRAFT_NEW, entity = OrderItems_.CDS_NAME)
    public void beforeCreateOrderItems(DraftNewEventContext context, OrderItems orderitem){
        orderitem.setOrderNumberOrderNumber(currentOrderID);
        orderitem.setOrderItemNumber(getLatestOrderNumberItem(currentOrderID));
    }

    @Before(event = CqnService.EVENT_CREATE, entity = OrderItems_.CDS_NAME)
    public void validateOrderItems(List<OrderItems> orderitems){
        for(OrderItems orderitem : orderitems){
            int index = orderitems.indexOf(orderitem);
            int itemNumber = OrderItemNumbers.get(index);
            orderitem.setOrderNumberOrderNumber(currentOrderID);
            orderitem.setOrderItemNumber(itemNumber);
            List<Materials> material = db.run(
                Select.from(Materials_.CDS_NAME).where(
                    t->t.get("MaterialNumber").eq(orderitem.getMaterialNumber()).and(t.get("Language").eq("EN"))
                    )).listOf(Materials.class);
            if(material.isEmpty()) orderitem.setMaterialDescription("");
            else orderitem.setMaterialDescription(material.get(0).getMaterialDescription());
        }
    }

}
