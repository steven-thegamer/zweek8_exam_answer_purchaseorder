namespace db.schema;

entity Order {
        @readonly
        key OrderNumber : String(10);
        @mandatory
        DocumentType : String(4) default 'NB';
        @mandatory
        CompanyCode : String(4);
        @mandatory
        Supplier : String(10);
        @mandatory
        PurchasingOrganization : String(4);
        @mandatory
        PurchasingGroup : String(3);
        @readonly
        CreatedDate : Date;
        @readonly
        CreatedBy : String default '47818';
        OrderItem : Composition of many OrderItem on OrderItem.OrderNumber = $self;
        TotalNetPrice : Decimal(16, 3) @readonly;
        @readonly
        Sent : Boolean default false;
}

entity OrderItem {
        @readonly
        key OrderNumber : Association to one Order;
        @readonly
        key OrderItemNumber : Integer;
        @mandatory
        MaterialNumber : String(40);
        @readonly
        MaterialDescription : String;
        @mandatory
        Quantity : Double;
        @mandatory
        Unit : String(3);
        @mandatory
        NetPrice : Double;
        @mandatory
        Plant : String(4);
}

entity Material {
    key MaterialNumber : String(40);
    key Language : String(2);
        MaterialDescription : String;
}

entity Units {
        key code : String(3);
        description : String;
}

entity Vendor {
    key Supplier : String(10);
        SupplierDescription : String;
        CountryRegion : String(3);
}