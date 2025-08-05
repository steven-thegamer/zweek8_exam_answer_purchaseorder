package com.cap.exam.purchaseorder.handlers;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import com.sap.cds.Result;
import com.sap.cds.ql.Insert;
import com.sap.cds.ql.Select;
import com.sap.cds.services.ServiceException;
import com.sap.cds.services.handler.EventHandler;
import com.sap.cds.services.handler.annotations.Before;
import com.sap.cds.services.handler.annotations.On;
import com.sap.cds.services.handler.annotations.ServiceName;
import com.sap.cds.services.persistence.PersistenceService;

import cds.gen.mainservice.CreateMaterialContext;
import cds.gen.mainservice.Materials;
import cds.gen.mainservice.Materials_;

@Component
@ServiceName("MainService")
public class CreateMaterialHandler implements EventHandler {

    @Autowired
    PersistenceService db;

    @Before(event = CreateMaterialContext.CDS_NAME)
    public void beforeCreateMaterial(CreateMaterialContext context){
        Result checkResult = db.run(Select.from(Materials_.CDS_NAME).where(
            t -> t.get("MaterialNumber").eq(context.getMaterial()).and(t.get("Language").eq("EN"))));
        if (checkResult.rowCount() > 0) throw new ServiceException("Material already existed!");
    }

    @On(event = CreateMaterialContext.CDS_NAME)
    public void onCreateMaterial(CreateMaterialContext context){
        Materials newMaterial = Materials.create();
        newMaterial.setMaterialNumber(context.getMaterial());
        newMaterial.setMaterialDescription(context.getMaterialDescription());
        newMaterial.setLanguage("EN");
        db.run(Insert.into(Materials_.CDS_NAME).entry(newMaterial));
        context.setCompleted();
    }

}
