using MainService as service from '../../srv/services';
annotate service.Orders with @(
    UI.SelectionFields : [
        OrderNumber,
        CreatedDate,
        Sent,
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : OrderNumber,
            Label : '{i18n>Ordernumber}',
        },
        {
            $Type : 'UI.DataField',
            Value : DocumentType,
            Label : '{i18n>Documenttype}',
        },
        {
            $Type : 'UI.DataField',
            Value : CreatedDate,
            Label : '{i18n>Createddate}',
        },
        {
            $Type : 'UI.DataField',
            Value : Sent,
            Label : '{i18n>Sent}',
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'MainService.SendToSAPGUI',
            Label : '{i18n>Sendtosapgui}',
        },
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>General}',
            ID : 'General',
            Target : '@UI.FieldGroup#General',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>Items}',
            ID : 'Items',
            Target : 'OrderItem/@UI.LineItem#Items',
        },
    ],
    UI.FieldGroup #General : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : OrderNumber,
                Label : '{i18n>Ordernumber}',
            },
            {
                $Type : 'UI.DataField',
                Value : DocumentType,
                Label : '{i18n>Documenttype}',
            },
            {
                $Type : 'UI.DataField',
                Value : CompanyCode,
                Label : '{i18n>Companycode}',
            },
            {
                $Type : 'UI.DataField',
                Value : PurchasingGroup,
                Label : '{i18n>Purchasinggroup}',
            },
            {
                $Type : 'UI.DataField',
                Value : PurchasingOrganization,
                Label : '{i18n>Purchasingorganization}',
            },
            {
                $Type : 'UI.DataField',
                Value : CreatedDate,
                Label : '{i18n>Createddate}',
            },
            {
                $Type : 'UI.DataField',
                Value : CreatedBy,
                Label : '{i18n>Createdby}',
            },
            {
                $Type : 'UI.DataField',
                Value : Supplier,
                Label : '{i18n>Supplier}',
            },
        ],
    },
    UI.HeaderInfo : {
        TypeName : '{i18n>Order}',
        TypeNamePlural : '{i18n>Orders}',
        Title : {
            $Type : 'UI.DataField',
            Value : OrderNumber,
        },
        TypeImageUrl : 'sap-icon://customer-order-entry',
    },
    Common.SideEffects#ReactonItemCreationOrDeletion : {
        $Type : 'Common.SideEffectsType',
        TargetProperties : [
            'TotalNetPrice',
        ],
        SourceEntities : [
            OrderItem
        ],
    },
    UI.HeaderFacets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>Header}',
            ID : 'i18nHeader',
            Target : '@UI.FieldGroup#i18nHeader',
        },
    ],
    UI.FieldGroup #i18nHeader : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : TotalNetPrice,
                Label : '{i18n>TotalNetPrice}',
            },
        ],
    },
);

annotate service.Orders with {
    @Common.Label : '{i18n>Ordernumber}'
    OrderNumber
};

annotate service.Orders with {
    @Common.Label : '{i18n>Createddate}'
    CreatedDate 
};

annotate service.Orders with {
    @Common.Label : '{i18n>Sent}'
    Sent
};

annotate service.OrderItems with @(
    UI.LineItem #Items : [
        {
            $Type : 'UI.DataField',
            Value : OrderItemNumber,
            Label : '{i18n>Orderitemnumber}',
        },
        {
            $Type : 'UI.DataField',
            Value : Quantity,
            Label : '{i18n>Quantity}',
        },
        {
            $Type : 'UI.DataField',
            Value : Unit,
            Label : '{i18n>Unit}',
        },
        {
            $Type : 'UI.DataField',
            Value : Plant,
            Label : '{i18n>Plant}',
        },
        {
            $Type : 'UI.DataField',
            Value : NetPrice,
            Label : '{i18n>Netprice}',
        },
        {
            $Type : 'UI.DataField',
            Value : MaterialNumber,
            Label : '{i18n>Materialnumber}',
        },
        {
            $Type : 'UI.DataField',
            Value : MaterialDescription,
            Label : '{i18n>Materialdescription}',
        },
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>General}',
            ID : 'General',
            Target : '@UI.FieldGroup#General',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>Material}',
            ID : 'i18nMaterial',
            Target : '@UI.FieldGroup#i18nMaterial',
        },
    ],
    UI.FieldGroup #General : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : Plant,
                Label : '{i18n>Plant}',
            },
            {
                $Type : 'UI.DataField',
                Value : NetPrice,
                Label : '{i18n>NetPrice}',
            },
            {
                $Type : 'UI.DataField',
                Value : Quantity,
                Label : '{i18n>Quantity}',
            },
            {
                $Type : 'UI.DataField',
                Value : Unit,
                Label : '{i18n>Unit}',
            },
        ],
    },
    UI.FieldGroup #i18nMaterial : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : MaterialNumber,
                Label : '{i18n>MaterialNumber}',
            },
            {
                $Type : 'UI.DataField',
                Value : MaterialDescription,
                Label : '{i18n>MaterialDescription}',
            },
        ],
    },
    UI.HeaderInfo : {
        TypeName : '{i18n>Item}',
        TypeNamePlural : '{i18n>Items}',
        Title : {
            $Type : 'UI.DataField',
            Value : OrderItemNumber,
        },
    },
);

annotate service.Vendors with {
    Supplier @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Vendors',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : Supplier,
                    ValueListProperty : 'Supplier',
                },
                {
                    $Type : 'Common.ValueListParameterInOut',
                    ValueListProperty : 'SupplierDescription',
                    LocalDataProperty : SupplierDescription,
                },
                {
                    $Type : 'Common.ValueListParameterInOut',
                    ValueListProperty : 'CountryRegion',
                    LocalDataProperty : CountryRegion,
                },
            ],
            Label : 'Supplier',
        },
        Common.ValueListWithFixedValues : true,
        Common.Text : SupplierDescription,
        Common.FieldControl : #Mandatory,
        Common.Text.@UI.TextArrangement : #TextFirst,
)};

annotate service.Orders with {
    Supplier @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Vendors',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : Supplier,
                    ValueListProperty : 'Supplier',
                },
            ],
            Label : '{i18n>Vendors}',
        },
        Common.ValueListWithFixedValues : true,
)};

annotate service.OrderItems with {
    MaterialNumber @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Materials',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : MaterialNumber,
                    ValueListProperty : 'MaterialNumber',
                },
                {
                    $Type : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty : 'Language',
                },
            ],
            Label : '{i18n>Materials}',
        },
        Common.ValueListWithFixedValues : false,
        );
    };

annotate service.OrderItems with {
    MaterialDescription @(
        Common.FieldControl : #ReadOnly,
        )
};

annotate service.Materials with {
    MaterialNumber @Common.Text : MaterialDescription
};

annotate service.OrderItems with {
    Unit @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Unit',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : Unit,
                    ValueListProperty : 'code',
                },
            ],
            Label : 'Unit',
            PresentationVariantQualifier : 'vh_OrderItems_Unit',
        },
        Common.ValueListWithFixedValues : true,
        )};

annotate service.Unit with {
    code @Common.Text : description
};

annotate service.Unit with @(
    UI.PresentationVariant #vh_OrderItems_Unit : {
        $Type : 'UI.PresentationVariantType',
        SortOrder : [
            {
                $Type : 'Common.SortOrderType',
                Property : code,
                Descending : false,
            },
        ],
    }
);

annotate service.Orders with {
    TotalNetPrice @Measures.ISOCurrency : '$'
};

