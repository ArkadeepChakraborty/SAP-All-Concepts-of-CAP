namespace hotel;
using { cuid, managed } from '@sap/cds/common';

entity Room : cuid, managed {
    RoomNumber: String(50);
    RoomType: String(50);
    Price : Decimal(9,2);
    Status: String(100);

    Reservations: Association to many Reservation on Reservations.Room = $self;
}

entity Guest : cuid, managed {
    Name: String(100);
    Email: String(100);

    Reservations: Association to many Reservation on Reservations.Guest = $self;
}

entity Reservation : cuid,managed {
    CheckInDate: Date;
    CheckOutDate: Date;
    Status: String(100);
    Guest: Association to Guest;
    Room: Association  to Room;

    ReservationServices: Composition of many ReservationService on ReservationServices.Reservation = $self;
}

entity ReservationService : cuid,managed {
    ServiceName: String(100);
    Price: Integer;
    Quantity: Integer;

    Reservation: Association to Reservation;
}