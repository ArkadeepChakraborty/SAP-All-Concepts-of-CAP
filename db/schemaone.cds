namespace employeeleave;
using { cuid,managed } from '@sap/cds/common';


entity Employee : cuid, managed {
    Name: String(100);
    Email: String(100);
    Active: Boolean;

    leaverequests: Association to many LeaveRequest on leaverequests.employee = $self;
}

entity LeaveRequest : cuid, managed {
    LeaveDays: Integer;
    Status: String(100);
    employee: Association to Employee;
}