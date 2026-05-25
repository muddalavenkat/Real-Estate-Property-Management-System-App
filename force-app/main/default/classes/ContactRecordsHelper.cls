public with sharing class ContactRecordsHelper 
{
    public static void GetContactRecords()
    {
        list<contact> contactRecords = [select id, name, title, email, phone, mobilephone, accountid, account.name
                                        from contact];
        system.debug('Total No.of Records Count is... '+ contactRecords.size());
        if(! contactRecords.isEmpty())
        {
            for(contact contactRec : contactRecords)
            {
                system.debug('Contact Record id is..' + contactRec);
            }
        }

    } 
}