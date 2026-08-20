using {hotel as hl} from '../db/schema';

service MyService @(path:'/hotel') @(requires: 'authenticated-user'){

    @restrict:[
      { grant: 'READ', to: 'Receptionist' },
      {grant:'*', to:'HotelAdmin'}
    ]
  entity Room as projection on hl.Room;
  @restrict:[
      {grant:'*', to:['HotelAdmin', 'Receptionist']}
    ]
  entity Guest as projection on hl.Guest;
  @restrict:[
      {grant:'*', to:['HotelAdmin', 'Receptionist']}
    ]
  entity Reservation as projection on hl.Reservation;
  @restrict:[
      {grant:'*', to:['HotelAdmin', 'Receptionist']}
    ]
  entity ReservationService as projection on hl.ReservationService;

}