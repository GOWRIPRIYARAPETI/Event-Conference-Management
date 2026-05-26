namespace event.management;

using {managed} from '@sap/cds/common';

type EventStatus        : String enum {
    Draft;
    Published;
    Cancelled;
    Closed;
}

type RegistrationStatus : String enum {
    Confirmed;
    Waitlisted;
    Cancelled;
}

type EventType          : String enum {
    Conference;
    Training;
    Workshop;
    Webinar;
}

entity Venues : managed {
    key ID         : UUID;
        venueCode  : String(10);
        name       : String(100);
        location   : String(200);
        capacity   : Integer;
        facilities : LargeString;
}

entity Events : managed {
    key ID                   : UUID;
        eventCode            : String(20);
        title                : String(200);
        description          : LargeString;
        eventType            : EventType;

        startDateTime        : Timestamp;
        endDateTime          : Timestamp;

        venue                : Association to Venues;

        maxCapacity          : Integer;
        currentRegistrations : Integer default 0;

        status               : EventStatus default 'Draft';

        organizer            : String(100);

        sessions             : Composition of many Sessions
                                   on sessions.event = $self;
        registrations        : Association to many Registrations
                                   on registrations.event = $self;

        capacityCriticality  : Integer;
}

entity Sessions : managed {
    key ID           : UUID;

        event        : Association to Events;

        title        : String(200);
        speaker      : String(100);

        startTime    : Timestamp;
        endTime      : Timestamp;

        roomNo       : String(20);
        maxAttendees : Integer;
}

entity Registrations : managed {
    key ID               : UUID;

        event            : Association to Events;
        employeeID       : String(50);

        registrationDate : Timestamp;

        status           : RegistrationStatus;

        preferences      : Composition of many SessionPreferences
                               on preferences.registration = $self;

        feedback         : Composition of one EventFeedback
                               on feedback.registration = $self;
}

entity SessionPreferences {
    key ID           : UUID;

        registration : Association to Registrations;
        session      : Association to Sessions;
}

entity EventFeedback : managed {
    key ID            : UUID;

        registration  : Association to Registrations;

        overallRating : Integer;
        contentRating : Integer;
        speakerRating : Integer;

        comments      : LargeString;

        submittedAt   : Timestamp;
}
