using ZAPI_SALES_ORDER_SRV from './external/ZAPI_SALES_ORDER_SRV.cds';

service ZAPI_SALES_ORDER_SRVSampleService {
    
    entity A_SalesOrder as projection on ZAPI_SALES_ORDER_SRV.A_SalesOrder
        {        key SalesOrder, SalesOrderType, SalesOrganization, DistributionChannel, OrganizationDivision, to_Item, SoldToParty, PurchaseOrderByCustomer}

                entity A_SalesOrderItem as projection on ZAPI_SALES_ORDER_SRV.A_SalesOrderItem
                    {        key SalesOrder, key SalesOrderItem, HigherLevelItem, HigherLevelItemUsage, SalesOrderItemCategory, SalesOrderItemText, PurchaseOrderByCustomer    }    
;
}