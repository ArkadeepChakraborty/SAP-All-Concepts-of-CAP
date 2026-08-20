namespace flight;
using { cuid, managed } from '@sap/cds/common';

entity Flight: cuid, managed{
    Destination: String(100);
    TicketPrice: Decimal(9,2);
    AvailableSeats: Integer;

    Bookings: Association to many Booking on Bookings.Flight = $self;
}

entity Passenger : cuid,managed {
    Name: String(100);

    Bookings: Composition of many Booking on Bookings.Passenger = $self;
}

entity Booking : cuid,managed {
    NumberofSeats: Integer;
    TotalAmount: Integer;

    Passenger: Association to Passenger;
    Flight: Association to Flight;

}
