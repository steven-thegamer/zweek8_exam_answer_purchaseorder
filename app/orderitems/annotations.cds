using MainService as service from '../../srv/services';
annotate service.OrderItems with @(
    UI.SelectionFields : [
        OrderNumber_OrderNumber,
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : OrderNumber_OrderNumber,
        },
        {
            $Type : 'UI.DataField',
            Value : OrderItemNumber,
            Label : '{i18n>Item}',
        },
        {
            $Type : 'UI.DataField',
            Value : MaterialNumber,
            Label : '{i18n>Materialnumber}',
        },
    ],
    UI.UpdateHidden : true,
    UI.DeleteHidden : true,
);

annotate service.OrderItems with {
    OrderNumber @Common.Label : '{i18n>Ordernumber}'
};

