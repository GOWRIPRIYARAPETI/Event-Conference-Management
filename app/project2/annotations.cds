using {RegistrationService} from '../../srv/registration-service';



annotate RegistrationService.Registrations with @(

    UI.HeaderInfo : {

        TypeName       : 'Registration',

        TypeNamePlural : 'Registrations',

        Title : {
            Value : employeeID
        },

        Description : {
            Value : status
        }

    },


    UI.SelectionFields : [

        employeeID,
        status,
        registrationDate

    ],


    UI.LineItem : [

        {
            $Type : 'UI.DataField',
            Value : employeeID
        },

        {
            $Type : 'UI.DataField',
            Value : event.title
        },

        {
            $Type : 'UI.DataField',
            Value : registrationDate
        },

        {
            $Type : 'UI.DataField',
            Value : status
        }

    ],


    UI.Facets : [

        {
            $Type  : 'UI.ReferenceFacet',
            ID     : 'GeneralFacet',
            Label  : 'General Information',
            Target : '@UI.FieldGroup#General'
        },

        {
            $Type  : 'UI.ReferenceFacet',
            ID     : 'EventFacet',
            Label  : 'Event Information',
            Target : '@UI.FieldGroup#Event'
        },

        {
            $Type  : 'UI.ReferenceFacet',
            ID     : 'FeedbackFacet',
            Label  : 'Feedback Form',
            Target : 'feedback/@UI.FieldGroup#FeedbackDetails'
        }

    ],


    UI.FieldGroup #General : {

        Data : [

            {
                Label : 'Employee ID',
                Value : employeeID
            },

            {
                Label : 'Registration Date',
                Value : registrationDate
            },

            {
                Label : 'Status',
                Value : status
            }

        ]

    },


   UI.FieldGroup #Event : {

    Data : [

        {
            $Type : 'UI.DataField',
            Label : 'Event Title',
            Value : event.title
        },

        {
            $Type : 'UI.DataField',
            Label : 'Event Type',
            Value : event.eventType
        },

        {
            $Type : 'UI.DataField',
            Label : 'Organizer',
            Value : event.organizer
        },

        {
            $Type : 'UI.DataField',
            Label : 'Event Status',
            Value : event.status
        }

    ]

},

    UI.FieldGroup #FeedbackDetails : {

        Data : [

            {
                Label : 'Overall Rating',
                Value : feedback.overallRating
            },

            {
                Label : 'Content Rating',
                Value : feedback.contentRating
            },

            {
                Label : 'Speaker Rating',
                Value : feedback.speakerRating
            },

            {
                Label : 'Comments',
                Value : feedback.comments
            },

            {
                Label : 'Submitted At',
                Value : feedback.submittedAt
            }

        ]

    },


    UI.Identification : [

        {
            $Type  : 'UI.DataFieldForAction',
            Action : 'RegistrationService.cancelRegistration',
            Label  : 'Cancel Registration'
        },

        {
            $Type  : 'UI.DataFieldForAction',
            Action : 'RegistrationService.promoteFromWaitlist',
            Label  : 'Promote Waitlist'
        }

    ]

);



annotate RegistrationService.EventFeedback with @(

    UI.HeaderInfo : {

        TypeName       : 'Feedback',

        TypeNamePlural : 'Feedback Entries',

        Title : {
            Value : comments
        }

    },


    UI.SelectionFields : [

        overallRating,
        submittedAt

    ],


    UI.LineItem : [

        {
            $Type : 'UI.DataField',
            Value : overallRating
        },

        {
            $Type : 'UI.DataField',
            Value : contentRating
        },

        {
            $Type : 'UI.DataField',
            Value : speakerRating
        },

        {
            $Type : 'UI.DataField',
            Value : comments
        },

        {
            $Type : 'UI.DataField',
            Value : submittedAt
        }

    ],


    UI.Facets : [

        {
            $Type  : 'UI.ReferenceFacet',
            ID     : 'FeedbackDetailsFacet',
            Label  : 'Feedback Details',
            Target : '@UI.FieldGroup#FeedbackDetails'
        }

    ],


    UI.FieldGroup #FeedbackDetails : {

        Data : [

            {
                Label : 'Overall Rating',
                Value : overallRating
            },

            {
                Label : 'Content Rating',
                Value : contentRating
            },

            {
                Label : 'Speaker Rating',
                Value : speakerRating
            },

            {
                Label : 'Comments',
                Value : comments
            },

            {
                Label : 'Submitted At',
                Value : submittedAt
            }

        ]

    }

);