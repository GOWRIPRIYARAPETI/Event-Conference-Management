const cds = require('@sap/cds');

const { SELECT, UPDATE, INSERT } = cds.ql;

module.exports = cds.service.impl(async function () {

    const { Events } = this.entities;

    const db = await cds.connect.to('db');



    this.on('getCapacityStatus', async (req) => {

        const { eventID } = req.data;

        const event = await db.run(
            SELECT.one.from(Events).where({ ID: eventID })
        );

        if (!event) {
            req.error(404, 'Event Not Found');
        }

        const confirmedRegistrations = await db.run(
            SELECT.from('event.management.Registrations')
                .where({
                    event_ID: eventID,
                    status: 'Confirmed'
                })
        );

        const waitlistedRegistrations = await db.run(
            SELECT.from('event.management.Registrations')
                .where({
                    event_ID: eventID,
                    status: 'Waitlisted'
                })
        );

        return {
            registered: confirmedRegistrations.length,
            waitlisted: waitlistedRegistrations.length,
            available: event.maxCapacity - confirmedRegistrations.length
        };

    });



    this.after('READ', Events, (events) => {

        if (!Array.isArray(events)) {
            events = [events];
        }

        events.forEach(event => {

            const remainingSlots =
                event.maxCapacity - event.currentRegistrations;

            if (remainingSlots <= 0) {
                event.capacityCriticality = 1;
            }
            else if (remainingSlots <= 10) {
                event.capacityCriticality = 2;
            }
            else {
                event.capacityCriticality = 3;
            }

        });

    });



    this.on('registerForEvent', 'Events', async (req) => {

        const eventID = req.params[0].ID;

        const { employeeID } = req.data;

        const event = await db.run(
            SELECT.one.from(Events)
                .where({ ID: eventID })
        );

        if (!event) {
            req.error(404, 'Event not found');
        }

        if (event.status !== 'Published') {
            req.error(400, 'Only published events can accept registrations');
        }

        // duplicate check
        const duplicate = await db.run(
            SELECT.one.from('event.management.Registrations')
                .where({
                    event_ID: eventID,
                    employeeID: employeeID
                })
        );

        if (duplicate) {
            req.error(400, 'Employee already registered');
        }

        let registrationStatus = 'Confirmed';

        if (event.currentRegistrations >= event.maxCapacity) {
            registrationStatus = 'Waitlisted';
        }

        // await db.run(
        //     INSERT.into('event.management.Registrations')
        //         .entries({
        //             event_ID: eventID,
        //             employeeID: employeeID,
        //             registrationDate: new Date(),
        //             status: registrationStatus
        //         })
        // );
        const result = await db.run(
            INSERT.into('event.management.Registrations')
                .entries({

                    event_ID: eventID,

                    employeeID: employeeID,

                    registrationDate: new Date(),

                    status: registrationStatus,

                    feedback: {
                        overallRating: null,
                        contentRating: null,
                        speakerRating: null,
                        comments: null,
                        submittedAt: new Date()
                    }


                })

        );

        if (registrationStatus === 'Confirmed') {

            await db.run(
                UPDATE(Events)
                    .set({
                        currentRegistrations: { '+=': 1 }
                    })
                    .where({
                        ID: eventID
                    })
            );

        }

        return {
            message: `Registration ${registrationStatus}`
        };

    });



    this.on('publishEvent', 'Events', async (req) => {

        const eventID = req.params[0].ID;
        const event = await db.run(
            SELECT.one.from(Events)
                .where({ ID: eventID })
        );

        if (event.status === 'Cancelled') {
            req.error(400, 'Cancelled event cannot be published');
        }

        await db.run(
            UPDATE(Events)
                .set({
                    status: 'Published'
                })
                .where({
                    ID: eventID
                })
        );

        return {
            message: 'Event Published Successfully'
        };


    });



    this.on('closeRegistration', 'Events', async (req) => {

        const eventID = req.params[0].ID;

        await db.run(
            UPDATE(Events)
                .set({
                    status: 'Closed'
                })
                .where({
                    ID: eventID
                })
        );

        return {
            message: 'Registration Closed'
        };

    });



    this.on('cancelEvent', 'Events', async (req) => {

        const eventID = req.params[0].ID;

        const { reason } = req.data;

        const event = await db.run(
            SELECT.one.from(Events)
                .where({ ID: eventID })
        );

        if (!event) {
            req.error(404, 'Event Not Found');
        }

        await db.run(
            UPDATE(Events)
                .set({
                    status: 'Cancelled'
                })
                .where({
                    ID: eventID
                })
        );



        await db.run(
            UPDATE('event.management.Registrations')
                .set({
                    status: 'Cancelled'
                })
                .where({
                    event_ID: eventID
                })
        );
        await db.run(
            UPDATE(Events)
                .set({
                    currentRegistrations: 0
                })
                .where({
                    ID: eventID
                })
        );
        return {
            message: 'Event Cancelled Successfully'
        };

    });


});