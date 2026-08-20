using { library as my } from '../db/schemathree';

service MyService @(path : '/library') @(requires:'authenticated-user') {

  @restrict: [
    {
      grant: ['READ'],
      to: 'Student'
    },
    {
      grant: ['*'],
      to: 'Librarian'
    }
  ]

  entity Author    as projection on my.Author;
  entity Books     as projection on my.Books;
  entity Members   as projection on my.Members;
  entity Loans     as projection on my.Loan;
  entity LoanItems as projection on my.LoanItems;

  action BorrowBook(
    memberid : UUID,
    bookid   : UUID,
    quantity : Integer
  ) returns String;

  action ReturnBook(
    memberid : UUID,
    bookid   : UUID,
    quantity : Integer
  ) returns String;

  function AvailableBooks() returns many Books;

}