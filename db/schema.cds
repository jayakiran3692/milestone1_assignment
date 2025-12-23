namespace db;

using { managed, cuid } from '@sap/cds/common';

entity SalesOrderApproval : managed, cuid {
    key ID : UUID;
    salesOrderID : Integer;
    salesOrg : String;
    SoldToParty : Integer;
    netValue : Integer;
    currency : Integer;
    approvalStatus : String;
    approverComment : String;
    createdBy : String;
    createdAt : DateTime;
    salesOrder : Association to A_SalesOrder on salesOrder.SoldToParty = $self.SoldToParty
}

entity A_SalesOrder {
    key SalesOrder : Integer;
    SalesOrderType : String;
    SalesOrganization : Integer;
    DistributionChannel : Integer;
    OrganizationDivision : Integer;
    SoldToParty : Integer;
    PurchaseOrderByCustomer : String;
}