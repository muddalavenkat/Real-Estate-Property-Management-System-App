public class DMLOperationsHelper 
{	
    public static void upsertTheRecords()
    {
        list<case> casesToUpsert = new list<case>();
        //get all the records to get updated...
        for(case newCase : [select id,status,priority
                           		from case 
                            where status = 'New'])
        {
            newCase.Priority = 'High';
            casesToUpsert.Add(newCase);
        }
        //creating a new Case records....
        Case cs = new Case();
            cs.Status = 'New';
            cs.Priority = 'High';
            cs.Origin = 'Phone';
            cs.type = 'Mechanical';        
    }
    public static void InsertAccountRecords()
    {
        Account acct = new Account();
        	acct.name = 'Venkata krishna';
        	acct.Rating = 'Hot';
        	acct.Active__c = 'Yes';
        	acct.SLA__c = 'Platinum';
        	acct.Type = 'Installation Partner';
        	insert acct;
    }
    
    public static void InsertBlukRecordsContacts(Integer MaxRecords)
    {
        
    }

}