using db.schema from '../db/schema';

service MainService {
    @odata.draft.enabled
    entity Orders as projection on schema.Order actions {
        action SendToSAPGUI();
    };
    entity OrderItems as projection on schema.OrderItem;
    @odata.draft.enabled
    entity Materials as projection on schema.Material;
    action CreateMaterial(Material : String(40), MaterialDescription : String @UI.MultiLineText);
    @odata.draft.enabled
    entity Vendors as projection on schema.Vendor;
    action CreateVendor(Supplier : String(10), SupplierDescription : String @UI.MultiLineText);
    entity Unit as projection on schema.Units;
}