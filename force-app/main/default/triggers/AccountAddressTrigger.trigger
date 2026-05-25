trigger AccountAddressTrigger on Account (before insert, before Update)
{
    for(Account acc : trigger.New)
    {
        if(acc.Match_Billing_Address__c == true)
        {
            acc.ShippingPostalCode = acc.BillingPostalCode;
        }
    }

}