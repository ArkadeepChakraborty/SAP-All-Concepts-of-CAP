import cds from '@sap/cds'
// import { UPDATE } from '@sap/cds/lib/ql/cds-ql';
export default cds.service.impl(async function () {
    const {Room, Reservation} = this.entities;

    this.before('CREATE','Room', async (req) => {
       if(req.data.Price <= 0){
        req.error(400, "Price must be greater than 0.");
       }
    });

    this.before('CREATE','Reservation', async (req) =>{
        const checkIn = new Date(req.data.CheckInDate);
        const checkOut = new Date(req.data.CheckOutDate);

        if(checkOut <= checkIn){
            req.error(400, "CheckOutDate must be greater than CheckInDate.");
        }
    });
 

    this.after('CREATE','Reservation', async (reservation) =>{
        if(!reservation.Room_ID){
            req.error(400, 'Room ID required');
        }
           await UPDATE(Room).set({
            Status: 'Occupied'
           }).where({ID: reservation.Room_ID}); 
        });
})