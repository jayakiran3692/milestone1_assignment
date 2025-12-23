using ZAPI_SALES_ORDER_SRVSampleService as service from '../../srv/ZAPI_SALES_ORDER_SRV';
annotate service.A_SalesOrder with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'SalesOrder',
                Value : SalesOrder,
            },
            {
                $Type : 'UI.DataField',
                Label : 'SalesOrderType',
                Value : SalesOrderType,
            },
            {
                $Type : 'UI.DataField',
                Label : 'SalesOrganization',
                Value : SalesOrganization,
            },
            {
                $Type : 'UI.DataField',
                Label : 'DistributionChannel',
                Value : DistributionChannel,
            },
            {
                $Type : 'UI.DataField',
                Label : 'OrganizationDivision',
                Value : OrganizationDivision,
            },
            {
                $Type : 'UI.DataField',
                Label : 'SoldToParty',
                Value : SoldToParty,
            },
            {
                $Type : 'UI.DataField',
                Label : 'PurchaseOrderByCustomer',
                Value : PurchaseOrderByCustomer,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'SalesOrder',
            Value : SalesOrder,
        },
        {
            $Type : 'UI.DataField',
            Label : 'SalesOrderType',
            Value : SalesOrderType,
        },
        {
            $Type : 'UI.DataField',
            Label : 'SalesOrganization',
            Value : SalesOrganization,
        },
        {
            $Type : 'UI.DataField',
            Label : 'DistributionChannel',
            Value : DistributionChannel,
        },
        {
            $Type : 'UI.DataField',
            Label : 'OrganizationDivision',
            Value : OrganizationDivision,
        },
    ],
    UI.SelectionFields : [
        SalesOrder,
        SoldToParty,
        to_Item.SalesOrderItem,
        to_Item.PurchaseOrderByCustomer,
        PurchaseOrderByCustomer,
        to_Item.SalesOrder,
    ],
    UI.SelectionPresentationVariant #tableView : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : 'Table View',
    },
    UI.LineItem #tableView : [
        {
            $Type : 'UI.DataField',
            Value : SoldToParty,
        },
        {
            $Type : 'UI.DataField',
            Value : SalesOrder,
        },
        {
            $Type : 'UI.DataField',
            Value : SalesOrganization,
            Label : 'SalesOrganization',
        },
        {
            $Type : 'UI.DataField',
            Value : PurchaseOrderByCustomer,
        },
        {
            $Type : 'UI.DataField',
            Value : OrganizationDivision,
            Label : 'OrganizationDivision',
        },
        {
            $Type : 'UI.DataField',
            Value : SalesOrderType,
            Label : 'SalesOrderType',
        },
        {
            $Type : 'UI.DataField',
            Value : DistributionChannel,
            Label : 'DistributionChannel',
        },
        {
            $Type : 'UI.DataField',
            Value : to_Item.SalesOrder,
        },
        {
            $Type : 'UI.DataField',
            Value : to_Item.PurchaseOrderByCustomer,
        },
        {
            $Type : 'UI.DataField',
            Value : to_Item.SalesOrderItem,
        },
        {
            $Type : 'UI.DataField',
            Value : to_Item.SalesOrderItemText,
            Label : 'SalesOrderItemText',
        },
        {
            $Type : 'UI.DataField',
            Value : to_Item.SalesOrderItemCategory,
            Label : 'SalesOrderItemCategory',
        },
    ],
    UI.SelectionPresentationVariant #tableView1 : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem#tableView',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
        Text : 'Table View 1',
    },
);

annotate service.A_SalesOrder with {
    SalesOrder @Common.Label : 'SalesOrder'
};

annotate service.A_SalesOrder with {
    SoldToParty @Common.Label : 'SoldToParty'
};

annotate service.A_SalesOrderItem with {
    SalesOrderItem @Common.Label : 'to_Item/SalesOrderItem'
};

annotate service.A_SalesOrderItem with {
    PurchaseOrderByCustomer @Common.Label : 'to_Item/PurchaseOrderByCustomer'
};

annotate service.A_SalesOrder with {
    PurchaseOrderByCustomer @Common.Label : 'PurchaseOrderByCustomer'
};

annotate service.A_SalesOrderItem with {
    SalesOrder @Common.Label : 'to_Item/SalesOrder'
};

