using MainService as service from '../../srv/services';
annotate service.Vendors with @(
    UI.LineItem : [
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'MainService.EntityContainer/CreateVendor',
            Label : 'CreateVendor',
        },
        {
            $Type : 'UI.DataField',
            Value : Supplier,
            Label : 'Supplier',
        },
        {
            $Type : 'UI.DataField',
            Value : SupplierDescription,
            Label : 'SupplierDescription',
        },
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'General',
            ID : 'General',
            Target : '@UI.FieldGroup#General',
        },
    ],
    UI.FieldGroup #General : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : Supplier,
                Label : 'Supplier',
            },
            {
                $Type : 'UI.DataField',
                Value : SupplierDescription,
                Label : 'Supplier Description',
            },
            {
                $Type : 'UI.DataField',
                Value : CountryRegion,
                Label : 'Country/Region',
            },
        ],
    },
    UI.SelectionFields : [
        CountryRegion,
    ],
);

annotate service.Vendors with {
    CountryRegion @Common.Label : 'CountryRegion' @(
        Common.FilterDefaultValue : 'ID',
        Common.FieldControl : #ReadOnly,
    )
};

annotate service.Vendors with @(Capabilities : {
    Insertable : false,
    Updatable  : true,
    Deletable  : true
});
annotate service.Vendors with {
    SupplierDescription @Common.FieldControl : #Optional
};

