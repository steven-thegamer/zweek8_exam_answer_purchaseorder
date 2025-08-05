package com.cap.exam.purchaseorder.handlers;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.sap.cds.Result;
import com.sap.cds.ql.Update;
import com.sap.cds.services.ServiceException;
import com.sap.cds.services.handler.EventHandler;
import com.sap.cds.services.handler.annotations.On;
import com.sap.cds.services.handler.annotations.ServiceName;
import com.sap.cds.services.persistence.PersistenceService;

import cds.gen.mainservice.Orders;
import cds.gen.mainservice.OrdersSendToSAPGUIContext;
import cds.gen.mainservice.Orders_;

@Component
@ServiceName("MainService")
public class SendToSAPGUIHandler implements EventHandler {

    @Autowired
    PersistenceService db;

    @On(event = OrdersSendToSAPGUIContext.CDS_NAME)
    public void onSend(OrdersSendToSAPGUIContext context){
        Result result = db.run(context.getCqn());
        if (result.rowCount() == 0) throw new ServiceException("Data not activated, unable to send!");
        Orders order = result.single(Orders.class);
        order.setSent(true);
        db.run(Update.entity(Orders_.CDS_NAME).entry(order));
        context.getMessages().success("The order was successfully sent!");
        context.setCompleted();
    }

}
