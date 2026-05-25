trigger SoqlTriggerNotBulk on Account (after Update) 
{
    for(Account a :Trigger.New)
    {
        Opportunity[] opps = [select id,Name,CloseDate 
                            From Opportunity where AccountId =: a.id];
        
        
    }

}