const cds = require('@sap/cds');

const { SELECT, UPDATE } = cds.ql;

module.exports = cds.service.impl(async function () {

    const { Registrations, EventFeedback } = this.entities;

    const db = await cds.connect.to('db');


    this.before('register', async (req) => {

        const { eventID, employeeID } = req.data;

        const event = await db.run(
            SELECT.one.from('event.management.Events')
                .where({ ID: eventID })
        );

        if (!event) {
            req.error(404, 'Event Not found');
        }

        if (event.status !== 'Published') {
            req.error(400, 'Registration allowed only for Published events');
        }

      const duplicate = await db.run(
    SELECT.one.from('event.management.Registrations')
        .where({
            event_ID: eventID,
            employeeID: employeeID
        })
        .and({
            status: { '!=': 'Cancelled' }
        })
);

        if (duplicate) {
            req.error(400, 'Employee already registered');
        }

    });

   this.before(
    ['CREATE','UPDATE'],
    EventFeedback,
    async(req)=>{

        req.data.submittedAt = new Date();

    }
);

    
  
    

    this.on('cancelRegistration', 'Registrations', async (req) => {

        const regID = req.params[0].ID;

        const registration = await db.run(
            SELECT.one.from(Registrations)
                .where({ ID: regID })
        );

        if (!registration) {
            req.error(404, 'Registration Not Found');
        }
if (registration.status === 'Cancelled') {
    req.error(400, 'Registration already cancelled');
}
const event = await db.run(
    SELECT.one.from('event.management.Events')
        .where({ ID: registration.event_ID })
);

if (event.currentRegistrations >= event.maxCapacity) {
    req.error(400, 'No seats available');
}
        await db.run(
            UPDATE(Registrations)
                .set({
                    status: 'Cancelled'
                })
                .where({
                    ID: regID
                })
        );



        if (registration.status === 'Confirmed') {

            await db.run(
                UPDATE('event.management.Events')
                    .set({
                        currentRegistrations: { '-=': 1 }
                    })
                    .where({
                        ID: registration.event_ID
                    })
            );

        }

 

        const waitlisted = await db.run(
            SELECT.one.from(Registrations)
                .where({
                    event_ID: registration.event_ID,
                    status: 'Waitlisted'
                })
                .orderBy('createdAt asc')
        );

        if (waitlisted) {

            await db.run(
                UPDATE(Registrations)
                    .set({
                        status: 'Confirmed'
                    })
                    .where({
                        ID: waitlisted.ID
                    })
            );

            await db.run(
                UPDATE('event.management.Events')
                    .set({
                        currentRegistrations: { '+=': 1 }
                    })
                    .where({
                        ID: registration.event_ID
                    })
            );

        }

        return {
            message: 'Registration cancelled successfully'
        };

    });

    



   this.on('promoteFromWaitlist','Registrations', async(req)=>{

    const regID = req.params[0].ID;

    const registration = await db.run(
        SELECT.one
        .from('event.management.Registrations')
        .where({ID:regID})
    );

    if(!registration){
        req.error(404,'Registration not found');
    }

    if(registration.status !== 'Waitlisted'){
        req.error(400,'Only waitlisted registration can be promoted');
    }

    const event = await db.run(
        SELECT.one
        .from('event.management.Events')
        .where({ID:registration.event_ID})
    );

    if(event.currentRegistrations >= event.maxCapacity){
        req.error(400,'No seats available');
    }

    await db.run(
        UPDATE('event.management.Registrations')
        .set({
            status:'Confirmed'
        })
        .where({
            ID:regID
        })
    );

    await db.run(
        UPDATE('event.management.Events')
        .set({
            currentRegistrations:{'+=':1}
        })
        .where({
            ID:event.ID
        })
    );

    return{
        message:'Registration promoted successfully'
    };

});
});