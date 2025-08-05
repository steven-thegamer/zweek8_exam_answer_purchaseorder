using MainService as service from '../../srv/services';
annotate service.Materials with @(
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : MaterialNumber,
            Label : 'MaterialNumber',
        },
        {
            $Type : 'UI.DataField',
            Value : MaterialDescription,
            Label : 'MaterialDescription',
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'MainService.EntityContainer/CreateMaterial',
            Label : 'CreateMaterial',
        },
    ],
    UI.SelectionFields : [
        Language,
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'General',
            ID : 'General',
            Target : '@UI.FieldGroup#General1',
        },
    ],
    UI.FieldGroup #General : {
        $Type : 'UI.FieldGroupType',
        Data : [
        ],
    },
    UI.FieldGroup #General1 : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : MaterialNumber,
                Label : 'Material Number',
            },
            {
                $Type : 'UI.DataField',
                Value : MaterialDescription,
                Label : 'MaterialDescription',
            },
            {
                $Type : 'UI.DataField',
                Value : Language,
                Label : 'Language',
            },
        ],
    },
);

annotate service.Materials with {
    @Common.Label : 'Language'
    @(
        Common.FilterDefaultValue : 'EN',
        Common.FieldControl : #ReadOnly,
    )
    Language 
};

annotate service.Materials with @(Capabilities : {
    Insertable : false,
    Updatable  : true,
    Deletable  : true
});
annotate service.Materials with {
    MaterialNumber @Common.FieldControl : #ReadOnly
};

annotate service.Materials with {
    MaterialDescription @(
        UI.MultiLineText : true,
        Common.FieldControl : #Optional,
    )
};

