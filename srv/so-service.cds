using {  db } from '../db/schema';
using { ZAPI_SALES_ORDER_SRV } from './external/ZAPI_SALES_ORDER_SRV';

service CatalogService @(requires: 'authenticated-user') {
   @readonly
   entity A_SalesOrder as projection on ZAPI_SALES_ORDER_SRV.A_SalesOrder {
     key SalesOrder,
     SalesOrderType,
     SalesOrganization,
     DistributionChannel,
     OrganizationDivision,
     SoldToParty,
     PurchaseOrderByCustomer
   };
   
   //@odata.draft.enabled
   @(restrict: [
     { grant: ['READ'], to: 'SO_Employee' },
     { grant: ['*'], to: 'SO_Manager' }
   ])
   entity SalesOrderApproval as projection on db.SalesOrderApproval {
        key ID,
        salesOrderID,
        salesOrg,
        SoldToParty,
        netValue,
        currency,
        approvalStatus,
        approverComment,
        createdBy,
        createdAt,
        salesOrder : Association to A_SalesOrder on salesOrder.SoldToParty = salesOrder.SoldToParty
    } actions {

      @(
        requires: 'SO_Manager',
        Common.SideEffects.TargetEntities: [SalesOrderApproval]
      )
      action approveSalesOrder() returns SalesOrderApproval;
      
      @(
        requires: 'SO_Manager',
        Common.SideEffects.TargetEntities: [SalesOrderApproval]
      )
      action rejectSalesOrder() returns SalesOrderApproval;
    };
}