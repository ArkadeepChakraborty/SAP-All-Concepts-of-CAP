import cds from '@sap/cds';

export default cds.service.impl(async function(){
    const { LeaveRequest,Employee } = this.entities;
    this.before('CREATE','LeaveRequest', async (req) =>{
        if(req.data.LeaveDays <= 0){
            req.error(400, 'Leave days must be greater than 0.');
            
        }
    });

    this.before('CREATE','LeaveRequest', async (req) =>{
        req.data.Status = 'PENDING';
    });

    this.before('CREATE','LeaveRequest', async (req) =>{
        if(req.data.LeaveDays > 30){
            req.error(400, "LeaveDays not given for 30+ Days.")
        }
    });

    this.before('CREATE','LeaveRequest', async (req) =>{
        const employee = await SELECT.one.from(Employee).where({ID:req.data.employee_ID});
        if(employee && !employee.Active){
            req.error(400, 'Employee is inactive');
        }
    });

})