using {flight as ft} from '../db/schematwo';

service FlightService @(path: '/flight') @(requires: 'authenticated-user') {

    @restrict: [
        { grant: 'READ', to: 'Passenger' },
        { grant: '*',    to: 'FlightAdmin' }
    ]
    entity Flight as projection on ft.Flight;

    @restrict: [
        { grant: 'READ', to: ['Passenger', 'FlightAdmin'] },
        { grant: '*',    to: 'FlightAdmin' }
    ]
    entity Passenger as projection on ft.Passenger;

    @restrict: [
        { grant: ['READ', 'CREATE'], to: 'Passenger' },
        { grant: '*',                to: 'FlightAdmin' }
    ]
    entity Booking as projection on ft.Booking;

}