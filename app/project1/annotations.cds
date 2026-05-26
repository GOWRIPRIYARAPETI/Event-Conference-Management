using {EventService} from '../../srv/event-service';

annotate EventService.Events with @(

    UI.HeaderInfo          : {
        TypeName      : 'Event',
        TypeNamePlural: 'Events',
        Title         : {Value: title},
        Description   : {Value: eventType}
    },

    UI.SelectionFields     : [
        eventCode,
        title,
        eventType,
        status,
        startDateTime
    ],

    UI.LineItem            : [

        {
            $Type: 'UI.DataField',
            Value: eventCode
        },

        {
            $Type: 'UI.DataField',
            Value: title
        },

        {
            $Type: 'UI.DataField',
            Value: eventType
        },

        {
            $Type: 'UI.DataField',
            Value: venue.name
        },

        {
            $Type: 'UI.DataField',
            Value: startDateTime
        },

        {
            $Type: 'UI.DataField',
            Value: endDateTime
        },

        {
            $Type: 'UI.DataField',
            Value: maxCapacity
        },

        {
            $Type      : 'UI.DataField',
            Value      : currentRegistrations,
            Label      : 'Registrations',
            Criticality: capacityCriticality
        },

        {
            $Type: 'UI.DataField',
            Value: status
        }

    ],

    UI.Facets              : [

        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'GeneralFacet',
            Label : 'General Information',
            Target: '@UI.FieldGroup#General'
        },

        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'VenueFacet',
            Label : 'Venue Information',
            Target: '@UI.FieldGroup#Venue'
        },

        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'CapacityFacet',
            Label : 'Capacity Information',
            Target: '@UI.FieldGroup#Capacity'
        },

        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'AuditFacet',
            Label : 'Audit Information',
            Target: '@UI.FieldGroup#Audit'
        },

        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'SessionsFacet',
            Label : 'Sessions',
            Target: 'sessions/@UI.LineItem'
        },

        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'RegistrationsFacet',
            Label : 'Registrations',
            Target: 'registrations/@UI.LineItem'
        },
    

    ],

    UI.FieldGroup #General : {

    Data: [

        {
            Label: 'Event Code',
            Value: eventCode
        },

        {
            Label: 'Title',
            Value: title
        },

        {
            Label: 'Description',
            Value: description
        },

        {
            Label: 'Event Type',
            Value: eventType
        },

        {
            Label: 'Status',
            Value: status
        }

    ]

    },

    UI.FieldGroup #Venue   : {

    Data: [

        {
            Label: 'Venue Name',
            Value: venue.name
        },

        {
            Label: 'Location',
            Value: venue.location
        },

        {
            Label: 'Venue Capacity',
            Value: venue.capacity
        }

    ]

    },

    UI.FieldGroup #Capacity: {

    Data: [

        {
            Label: 'Maximum Capacity',
            Value: maxCapacity
        },

        {
            Label: 'Current Registrations',
            Value: currentRegistrations
        }

    ]

    },

    UI.FieldGroup #Audit   : {

    Data: [

        {
            Label: 'Created At',
            Value: createdAt
        },

        {
            Label: 'Created By',
            Value: createdBy
        },

        {
            Label: 'Modified At',
            Value: modifiedAt
        },

        {
            Label: 'Modified By',
            Value: modifiedBy
        }

    ]

    },

    UI.Identification      : [

        {
            $Type : 'UI.DataFieldForAction',
            Action: 'EventService.registerForEvent',
            Label : 'Register'
        },

        {
            $Type : 'UI.DataFieldForAction',
            Action: 'EventService.publishEvent',
            Label : 'Publish Event'
        },

        {
            $Type : 'UI.DataFieldForAction',
            Action: 'EventService.closeRegistration',
            Label : 'Close Registration'
        },

        {
            $Type : 'UI.DataFieldForAction',
            Action: 'EventService.cancelEvent',
            Label : 'Cancel Event'
        }

    ]

);

annotate EventService.Sessions with @(

UI.LineItem: [

    {
        $Type: 'UI.DataField',
        Value: title
    },

    {
        $Type: 'UI.DataField',
        Value: speaker
    },

    {
        $Type: 'UI.DataField',
        Value: roomNo
    },

    {
        $Type: 'UI.DataField',
        Value: startTime
    },

    {
        $Type: 'UI.DataField',
        Value: endTime
    },

    {
        $Type: 'UI.DataField',
        Value: maxAttendees
    }

]

);


annotate EventService.Registrations with @(

UI.LineItem: [

    {
        $Type: 'UI.DataField',
        Value: employeeID
    },

    {
        $Type: 'UI.DataField',
        Value: registrationDate
    },

    {
        $Type: 'UI.DataField',
        Value: status
    }

]

);





annotate EventService.EventFeedback with @(

UI.LineItem : [

    {
        $Type : 'UI.DataField',
        Label : 'Employee',
        Value : registration.employeeID
    },

    {
        $Type : 'UI.DataField',
        Label : 'Overall Rating',
        Value : overallRating
    },

    {
        $Type : 'UI.DataField',
        Label : 'Content Rating',
        Value : contentRating
    },

    {
        $Type : 'UI.DataField',
        Label : 'Speaker Rating',
        Value : speakerRating
    },

    {
        $Type : 'UI.DataField',
        Label : 'Comments',
        Value : comments
    },

    {
        $Type : 'UI.DataField',
        Label : 'Submitted At',
        Value : submittedAt
    }

],

UI.FieldGroup #FeedbackForm : {

    Data : [

        {
            Label : 'Employee',
            Value : registration.employeeID
        },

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