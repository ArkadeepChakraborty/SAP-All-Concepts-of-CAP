import cds from '@sap/cds'

export default cds.service.impl(async function(){
    const {Booking,Flight} = this.entities;
    this.before('CREATE','Booking',async (req) =>{
        const flight = await SELECT.one.from(Flight).where({ID:req.data.Flight_ID});
        if(req.data.NumberofSeats <= 0){
            req.error(400,'Number of seats must be greater than 0.');
            
        }

        if(req.data.NumberofSeats > flight.AvailableSeats){
            req.error(400,'Requested seats must not be greater than the Available seats.');
        }
    });

    this.after('CREATE','Booking', async (booking) =>{
        const flight = await SELECT.one.from(Flight).where({ID:booking.Flight_ID});
        await UPDATE(Flight).set({AvailableSeats: flight.AvailableSeats - booking.NumberofSeats }).where({ID:booking.Flight_ID});
        await UPDATE(Booking).set({TotalAmount: flight.TicketPrice * booking.NumberofSeats }).where({ID:booking.ID});
    });

})