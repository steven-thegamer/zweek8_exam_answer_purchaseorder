package com.cap.exam.purchaseorder.handlers;

import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.sap.cds.ql.Delete;
import com.sap.cds.ql.cqn.AnalysisResult;
import com.sap.cds.ql.cqn.CqnAnalyzer;
import com.sap.cds.reflect.CdsModel;
import com.sap.cds.services.cds.CdsDeleteEventContext;
import com.sap.cds.services.cds.CqnService;
import com.sap.cds.services.handler.EventHandler;
import com.sap.cds.services.handler.annotations.After;
import com.sap.cds.services.handler.annotations.ServiceName;
import com.sap.cds.services.persistence.PersistenceService;

import cds.gen.mainservice.Materials_;
import cds.gen.mainservice.OrderItems_;
import cds.gen.mainservice.Orders_;
import cds.gen.mainservice.Vendors_;

@Component
@ServiceName("MainService")
public class DeleteMaterialVendorHandler implements EventHandler {

    @Autowired
    PersistenceService db;

    @After(event = CqnService.EVENT_DELETE, entity = Materials_.CDS_NAME)
    public void afterDeleteMaterial(CdsDeleteEventContext context){
        CdsModel cdsModel = context.getModel();
        CqnAnalyzer cqnAnalyzer = CqnAnalyzer.create(cdsModel);
        AnalysisResult result = cqnAnalyzer.analyze(context.getCqn());
        Map<String, Object> targetKeys = result.targetKeys();
        String materialNumber = (String) targetKeys.get("MaterialNumber");
        // Delete all materials with the same materialNumber but different languages
        db.run(Delete.from(Materials_.CDS_NAME).where(
            t->t.get("MaterialNumber").eq(materialNumber)
        ));
        // Delete all Order Items using the material Number
        db.run(Delete.from(OrderItems_.CDS_NAME).where(
            t->t.get("MaterialNumber").eq(materialNumber)
        ));   
    }

    @After(event = CqnService.EVENT_DELETE, entity = Vendors_.CDS_NAME)
    public void afterDeleteVendor(CdsDeleteEventContext context){
        CdsModel cdsModel = context.getModel();
        CqnAnalyzer cqnAnalyzer = CqnAnalyzer.create(cdsModel);
        AnalysisResult result = cqnAnalyzer.analyze(context.getCqn());
        Map<String, Object> targetKeys = result.targetKeys();
        String supplierNumber = (String) targetKeys.get("Supplier");
        // Delete all materials with the same materialNumber but different languages
        db.run(Delete.from(Vendors_.CDS_NAME).where(
            t->t.get("Supplier").eq(supplierNumber)
        ));
        // Delete all Order Items using the material Number
        db.run(Delete.from(Orders_.CDS_NAME).where(
            t->t.get("Supplier").eq(supplierNumber)
        ));   
    }

}
