public class DataBaseHelper 
{
    public static void GetRecordsCount()
    {
        //static Soql Query
        integer recordsCount = [Select Count() from Account];
        system.debug('total Records count from account is...'+recordsCount);
        
        //dynamic soql Query
        string accountsQuery = 'Select count() from Account';
        integer accountRecordsCount = Database.countQuery(accountsQuery);
        system.debug('total record count are...' + accountRecordsCount);
    }
    public static void GetCandidatesByLocation(string cityName)
    {
        if(cityName != null && cityName !='')
        {
            string candidatesQuery = 'select id,name,location__c,contact_number__c,email_id__c from Candidate__c where location__c =: cityName';
            list<Candidate__c> lstCands = Database.query(candidatesQuery);
            system.debug('collection size is.' + lstCands.size());
            if(lstCands.isEmpty())
            {
                for(Candidate__c cnd: lstCands)
                {
                    system.debug('Candidate Records are ....'+ cnd);
                }
            }
        }
        
    }
    public static void GetAllOppurtunityRecords(string AccountRecordName)
    {
        if(AccountRecordName != null && AccountRecordName != '')
        {
            map<id,account> mapAccounts = new map<id,account>([select id,name, rating,industry,AnnualRevenue
                                                               from account
                                                               where name =: AccountRecordName]);
        	if(! mapAccounts.isempty())
            {
                list<opportunity> lstoppty = [select id,name,amount,probability,closeDate,accountId 
                                              		from opportunity
                                             			where accountId IN : mapAccounts.keyset()];
                system.debug('total records are ...'+ lstoppty.size());
                if(! lstoppty.isempty())
                {
                    for(opportunity oppty : lstoppty)
                    {
                        system.debug('opportunity record details are...'+oppty);
                       
                    }
                }
            }
        }
    }
    public static void GetAllLeadAccounts()
    {
        list<lead> ldRecords = [select Id,name , company,Industry,AnnualRevenue,Phone,Email,Status,website 
                                	from lead];
        system.debug('Total Lead Records count is..'+ ldRecords.size());
        if(! ldRecords.isEmpty())
        {
            for(lead leadDetails : ldRecords)
            {
                system.debug('lead Id is..'+ leadDetails.id);
                system.debug('lead Name is ..'+ leadDetails.name);
                system.debug('company name is..'+ leadDetails.company);
                system.debug('Industry name is..'+leadDetails.Industry);
                system.debug('AnnualRevenue is ..'+ leadDetails.AnnualRevenue);
                system.debug('Lead Status is ..'+ leadDetails.Status);
                system.debug('Lead contact number is..'+ leadDetails.Phone);
                system.debug('--------------------------');
            }
        }
    }
    public static void GetAllAccountRecords()
    	{
        list<account> accRecords = [select Id, Name, Phone,fax,AnnualRevenue,Rating,Sla__c
                                   		from Account];
        system.debug('Total No.of Records Count is... '+ accRecords.size());
        if(! accRecords.isEmpty())
        {
         	for( Account accountRec	: accRecords)
            {
                system.debug('Account Record id is..' + accountRec.id);
                system.debug('Account Name is..'+ accountRec.name);
                system.debug('Account AnnualRevenue is..'+ accountRec.AnnualRevenue);
                system.debug('------------------------------------');
            }
        }
    }
}