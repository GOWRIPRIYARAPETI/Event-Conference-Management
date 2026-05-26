sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"project3/test/integration/pages/EventCapacityAnalyticsList",
	"project3/test/integration/pages/EventCapacityAnalyticsObjectPage"
], function (JourneyRunner, EventCapacityAnalyticsList, EventCapacityAnalyticsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('project3') + '/test/flp.html#app-preview',
        pages: {
			onTheEventCapacityAnalyticsList: EventCapacityAnalyticsList,
			onTheEventCapacityAnalyticsObjectPage: EventCapacityAnalyticsObjectPage
        },
        async: true
    });

    return runner;
});

