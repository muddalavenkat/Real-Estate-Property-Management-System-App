@isTest
public class AccountProcessorTest {

    @isTest
    static void testCountContacts() {

        // Create Accounts
        Account acc1 = new Account(Name = 'Test Account 1');
        Account acc2 = new Account(Name = 'Test Account 2');
        Account acc3 = new Account(Name = 'Test Account 3'); // No contacts
        insert new List<Account>{acc1, acc2, acc3};

        // Create Contacts
        Contact c1 = new Contact(LastName = 'Test1', AccountId = acc1.Id);
        Contact c2 = new Contact(LastName = 'Test2', AccountId = acc1.Id);
        Contact c3 = new Contact(LastName = 'Test3', AccountId = acc2.Id);
        insert new List<Contact>{c1, c2, c3};

        // Call future method
        Test.startTest();
        AccountProcessor.countContacts(new List<Id>{acc1.Id, acc2.Id, acc3.Id});
        Test.stopTest();

        // Fetch updated records
        List<Account> updatedAccounts = [
            SELECT Id, Number_Of_Contacts__c
            FROM Account
            WHERE Id IN :new List<Id>{acc1.Id, acc2.Id, acc3.Id}
        ];

        for (Account acc : updatedAccounts) {
            if (acc.Id == acc1.Id) {
                System.assertEquals(2, acc.Number_Of_Contacts__c);
            } else if (acc.Id == acc2.Id) {
                System.assertEquals(1, acc.Number_Of_Contacts__c);
            } else if (acc.Id == acc3.Id) {
                System.assertEquals(0, acc.Number_Of_Contacts__c);
            }
        }
    }
}