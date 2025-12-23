sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"com/ust/somoapp/salesordermonitoringapproval/test/integration/pages/A_SalesOrderList",
	"com/ust/somoapp/salesordermonitoringapproval/test/integration/pages/A_SalesOrderObjectPage",
	"com/ust/somoapp/salesordermonitoringapproval/test/integration/pages/A_SalesOrderItemObjectPage"
], function (JourneyRunner, A_SalesOrderList, A_SalesOrderObjectPage, A_SalesOrderItemObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('com/ust/somoapp/salesordermonitoringapproval') + '/test/flp.html#app-preview',
        pages: {
			onTheA_SalesOrderList: A_SalesOrderList,
			onTheA_SalesOrderObjectPage: A_SalesOrderObjectPage,
			onTheA_SalesOrderItemObjectPage: A_SalesOrderItemObjectPage
        },
        async: true
    });

    return runner;
});

