public class sObjectClass 
{
    public static void myMethod()
    {
        //creating a new SObject
        Account a1 = new Account();
        Contact c1 = new Contact();
        
        
        a1.Name = 'Test Account 1';
        a1.Active__c = 'True';
        
        c1.Department = 'Information Technology';
        
        
    }
}