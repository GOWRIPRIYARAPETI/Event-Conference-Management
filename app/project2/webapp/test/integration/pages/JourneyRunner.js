sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"project2/test/integration/pages/RegistrationsList",
	"project2/test/integration/pages/RegistrationsObjectPage",
	"project2/test/integration/pages/SessionPreferencesObjectPage"
], function (JourneyRunner, RegistrationsList, RegistrationsObjectPage, SessionPreferencesObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('project2') + '/test/flp.html#app-preview',
        pages: {
			onTheRegistrationsList: RegistrationsList,
			onTheRegistrationsObjectPage: RegistrationsObjectPage,
			onTheSessionPreferencesObjectPage: SessionPreferencesObjectPage
        },
        async: true
    });

    return runner;
});

