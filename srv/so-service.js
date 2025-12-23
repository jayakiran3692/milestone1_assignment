const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {
  const { SalesOrderApproval } = this.entities;
  const ext = await cds.connect.to('ZAPI_SALES_ORDER_SRV');


  this.on('READ', SalesOrderApproval, async (req, next) => {

    if (!req.user.is('SO_Manager')) {

      if (req.user.id) {
        req.query.where({ createdBy: req.user.id });
      }
    }

    
    const SalesOrderApproval = await next();
    if (!SalesOrderApproval) return SalesOrderApproval;


    await Promise.all(
      (Array.isArray(SalesOrderApproval) ? SalesOrderApproval : [SalesOrderApproval])
        .map(async o =>
          o.salesOrderNo &&
          (o.salesOrder = await ext
            .run(
              SELECT.one
                .from('ZAPI_SALES_ORDER_SRV.A_SalesOrder')
                .where({ SalesOrder: o.salesOrderNo })
            )
            .catch(e => console.error(e)))
        )
    );

    return SalesOrderApproval;
  });

  
  this.before('CREATE', SalesOrderApproval, async (req) => {
    req.data.createdBy = req.user.id;
    req.data.status = req.data.status || 'PENDING';
  });


  this.on('Accept', SalesOrderApproval, async (req) => {
    const { ID } = req.params[0];


    if (!req.user.is('SO_Manager')) {
      req.reject(403, 'Only managers can accept SalesOrderApprovals');
    }

    const SalesOrderApproval = await SELECT.one.from(SalesOrderApproval).where({ ID });
    
    if (!SalesOrderApproval) {
      req.reject(404, 'SalesOrderApproval not found');
    }

    if (SalesOrderApproval.status === 'ACCEPTED') {
      req.reject(400, 'SalesOrderApproval is already accepted');
    }

    await UPDATE(SalesOrderApproval)
      .set({ status: 'ACCEPTED' })
      .where({ ID });


    try {
      const postResult = await postSalesOrderApprovalToExternalSystem(SalesOrderApproval, ext);
      console.log('SalesOrderApproval posted to external system:', postResult);
      
      if (postResult && postResult.SalesOrder) {
        await UPDATE(SalesOrderApproval)
          .set({ salesOrderNo: postResult.SalesOrder })
          .where({ ID });
      }
    } catch (error) {
      console.error('Failed to post SalesOrderApproval to external system:', error);

      await UPDATE(SalesOrderApproval)
        .set({ status: 'PENDING' })
        .where({ ID });
      req.reject(500, 'Failed to post SalesOrderApproval to external system: ' + error.message);
    }

    return SELECT.one.from(SalesOrderApproval).where({ ID });
  });


  this.on('Reject', SalesOrderApproval, async (req) => {
    const { ID } = req.params[0];

    if (!req.user.is('SO_Manager')) {
      req.reject(403, 'Only managers can reject orders');
    }

    const SalesOrderApproval = await SELECT.one.from(SalesOrderApproval).where({ ID });
    
    if (!SalesOrderApproval) {
      req.reject(404, 'SalesOrderApproval not found');
    }

    if (SalesOrderApproval.status === 'REJECTED') {
      req.reject(400, 'SalesOrderApproval is already rejected');
    }


    await UPDATE(SalesOrderApproval)
      .set({ status: 'REJECTED' })
      .where({ ID });


    console.log('SalesOrderApproval rejected - not posted to external system');

    return SELECT.one.from(SalesOrderApproval).where({ ID });
  });


  async function postSalesOrderApprovalToExternalSystem(SalesOrderApproval, extService) {

    const payload = {
      SalesOrderType: 'OR',  
      SalesOrganization: '1010',  
      DistributionChannel: '10',  
      OrganizationDivision: '00',  
      SoldToParty: SalesOrderApproval.customer_ID || SalesOrderApproval.customer,
      PurchaseOrderByCustomer: SalesOrderApproval.orderNo,

    };


    const result = await extService.run(
      INSERT.into('ZAPI_SALES_ORDER_SRV.A_SalesOrder').entries(payload)
    );

    return result;
  }
});