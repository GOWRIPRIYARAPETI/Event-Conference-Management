
using { event.management as db } from '../db/schema';

service RegistrationService @(requires:'authenticated-user') {

    @odata.draft.enabled

    @(restrict:[
        {
            grant:['READ','WRITE'],
            to:['Employee']
        },
        {
            grant:'READ',
            to:['EventOrganizer']
        },
        {
            grant:'*',
            to:['Administrator']
        }
    ])

    entity Registrations
    as projection on db.Registrations {

        *,

        event : redirected to Events,

        feedback : redirected to EventFeedback

    }

    actions {

        @(requires:'Event.Register')
        action cancelRegistration();

        @(requires:'Event.Manage')
        action promoteFromWaitlist();

    };



    @(restrict:[
        {
            grant:'READ',
            to:[
                'Employee',
                'EventOrganizer',
                'Administrator'
            ]
        }
    ])

    entity Events
    as projection on db.Events;



    @(restrict:[
        {
            grant:'WRITE',
            to:['Employee']
        },
        {
            grant:'READ',
            to:[
                'EventOrganizer',
                'Administrator'
            ]
        }
    ])

    entity EventFeedback
    as projection on db.EventFeedback {

        *,

        registration : redirected to Registrations

    };



    @(requires:'Event.Register')

    action register(
        eventID:UUID,
        employeeID:String
    );

}