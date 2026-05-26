sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"project1/test/integration/pages/EventsList",
	"project1/test/integration/pages/EventsObjectPage",
	"project1/test/integration/pages/RegistrationsObjectPage"
], function (JourneyRunner, EventsList, EventsObjectPage, RegistrationsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('project1') + '/test/flp.html#app-preview',
        pages: {
			onTheEventsList: EventsList,
			onTheEventsObjectPage: EventsObjectPage,
			onTheRegistrationsObjectPage: RegistrationsObjectPage
        },
        async: true
    });

    return runner;
});

