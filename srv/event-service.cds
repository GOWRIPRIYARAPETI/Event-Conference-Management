
using {event.management as db} from '../db/schema';

service EventService @(requires: 'authenticated-user') {

    @odata.draft.enabled

    entity Events                 as
        projection on db.Events {
            *,
            registrations,
            sessions
        }
        actions {

            action registerForEvent(employeeID: String);

            action publishEvent();

            action cancelEvent(reason: String);

            action closeRegistration();
        };

    entity Venues                 as projection on db.Venues;

    entity Sessions               as projection on db.Sessions;

    entity Registrations          as projection on db.Registrations;

    entity EventFeedback          as projection on db.EventFeedback;

    function getCapacityStatus(eventID: UUID) returns {
        registered : Integer;
        waitlisted : Integer;
        available  : Integer;
    };

    @Aggregation.ApplySupported                   : {
        Transformations       : [
            'aggregate',
            'groupby',
            'filter',
            'top',
            'skip',
            'orderby'
        ],
        GroupableProperties   : [status],
        AggregatableProperties: [
            {Property: currentRegistrations},
            {Property: availableCapacity}
        ]
    }
    @Analytics.AggregatedProperty #RegisteredCount: {
        Name                : 'RegisteredCount',
        AggregationMethod   : 'sum',
        AggregatableProperty: currentRegistrations,
        ![@Common.Label]    : 'Registered'
    }
    @Analytics.AggregatedProperty #AvailableCount : {
        Name                : 'AvailableCount',
        AggregationMethod   : 'sum',
        AggregatableProperty: availableCapacity,
        ![@Common.Label]    : 'Available Capacity'
    }
    entity EventCapacityAnalytics as
        select from Events {
            key status,
                sum(currentRegistrations)               as currentRegistrations : Integer,
                sum(maxCapacity - currentRegistrations) as availableCapacity    : Integer
        }
        group by
            status;
}


// ─────────────────────────────────────────────
// SECURITY
// ─────────────────────────────────────────────

annotate EventService.Events with @(restrict: [

    {
        grant: 'READ',
        to   : [
            'Employee',
            'EventOrganizer',
            'Administrator'
        ]
    },

    {
        grant: [
            'CREATE',
            'UPDATE',
            'DELETE'
        ],
        to   : [
            'EventOrganizer',
            'Administrator'
        ]
    }

]);

annotate EventService.Venues with @(restrict: [{
    grant: 'READ',
    to   : [
        'Employee',
        'EventOrganizer',
        'Administrator'
    ]
}]);

annotate EventService.Sessions with @(restrict: [{
    grant: 'READ',
    to   : [
        'Employee',
        'EventOrganizer',
        'Administrator'
    ]
}]);

annotate EventService.Registrations with @(restrict: [

{
    grant: 'READ',
    to   : [
        'EventOrganizer',
        'Administrator'
    ]
}

]);

annotate EventService.EventFeedback with @(restrict: [

    {
        grant: 'READ',
        to   : [
            'EventOrganizer',
            'Administrator'
        ]
    },

    {
        grant: 'WRITE',
        to   : ['Employee']
    }

]);


// ─────────────────────────────────────────────
// ACTION SECURITY
// ─────────────────────────────────────────────

annotate EventService.Events actions {

    registerForEvent  @(restrict: [{
        grant: '*',
        to   : [
            'Employee',
            'Administrator'
        ]
    }]);

    publishEvent      @(restrict: [{
        grant: '*',
        to   : [
            'EventOrganizer',
            'Administrator'
        ]
    }]);

    cancelEvent       @(restrict: [{
        grant: '*',
        to   : [
            'EventOrganizer',
            'Administrator'
        ]
    }]);

    closeRegistration @(restrict: [{
        grant: '*',
        to   : [
            'EventOrganizer',
            'Administrator'
        ]
    }]);

};

annotate EventService.getCapacityStatus with @(restrict: [{
    grant: '*',
    to   : [
        'EventOrganizer',
        'Administrator'
    ]
}]);
