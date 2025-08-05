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

import cds.gen.mainservice.CreateVendorContext;
import cds.gen.mainservice.Vendors;
import cds.gen.mainservice.Vendors_;

@Component
@ServiceName("MainService")
public class CreateVendorHandler implements EventHandler {

    @Autowired
    PersistenceService db;

    @Before(event = CreateVendorContext.CDS_NAME)
    public void beforeCreateVendor(CreateVendorContext context){
        Result checkResult = db.run(Select.from(Vendors_.CDS_NAME).where(
            t -> t.get("Supplier").eq(context.getSupplier()).and(t.get("Language").eq("EN"))));
        if(checkResult.rowCount() > 0) throw new ServiceException("Vendor already existed!");
    }

    @On(event = CreateVendorContext.CDS_NAME)
    public void onCreateVendor(CreateVendorContext context){
        Vendors newVendor = Vendors.create();
        newVendor.setSupplier(context.getSupplier());
        newVendor.setSupplierDescription(context.getSupplierDescription());
        newVendor.setCountryRegion("ID");
        db.run(Insert.into(Vendors_.CDS_NAME).entry(newVendor));
        context.setCompleted();
    }

}
