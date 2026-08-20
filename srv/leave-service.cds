using {employeeleave as el} from '../db/schemaone';

service LeaveService @(path:'/leave') @(requires: 'authenticated-user'){

    @restrict:[
        {grant:'READ', to:'Employee'},
        {grant:'*', to:'LeaveAdmin'}
    ]
    entity Employee as projection on el.Employee;

    @restrict:[
        {grant:'*', to:['Employee', 'LeaveAdmin']}
    ]
    entity LeaveRequest as projection on el.LeaveRequest;

}