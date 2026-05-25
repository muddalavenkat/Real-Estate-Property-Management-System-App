trigger contactsValidationTrigger on Contact (before insert,before update)
{
    if((trigger.isInsert || trigger.isUpdate) && trigger.isBefore)
    {
        for(Contact conRecord : trigger.New)
        {
            if(conRecord.Title == null && conRecord.Title == '')
                conRecord.Title.AddError('Please enter the Designation.');
            else if(conRecord.Phone == null && conRecord.Phone == '')
                conRecord.Phone.AddError('Please enter the Valid Phone Number');
            else if(conRecord.Email == null && conRecord.Email =='')
                conRecord.Email.AddError('Please enter the Valid Email Address.');
        }
    }

}