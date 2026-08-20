namespace library;
using { cuid,managed } from '@sap/cds/common';

entity Author: cuid, managed {
    Name: String(100);
    Country: String(100);
    books: Association to many Books on books.Author = $self;
}

entity Books : cuid, managed {
    Title: String(100);
    Genre: String(100);
    Price: Decimal(9,2);
    AvailableCopies: Integer;
    Author: Association to Author;
}

entity Members : cuid, managed {
    Name: String(100);
    Email: String(100);
    Phone: String(100);
    loans: Association to many Loan on loans.Member = $self;
}

entity Loan : cuid, managed {
    LoanDate: Date;
    ReturnDate: Date;
    Member: Association to Members;
    loanItems: Composition of many LoanItems on loanItems.Loan = $self;
}

entity LoanItems: cuid, managed{
    Quantity: Integer;
    Loan: Association to Loan;
    Book: Association to Books;
}