@isTest
public class LeadProcessorTest {

    @isTest
    static void testBatchUpdate() {

        // Create 200 Leads
        List<Lead> leadList = new List<Lead>();

        for (Integer i = 0; i < 200; i++) {
            leadList.add(new Lead(
                LastName = 'TestLead' + i,
                Company = 'TestCompany'
            ));
        }

        insert leadList;

        // Execute batch
        Test.startTest();
        LeadProcessor lp = new LeadProcessor();
        Database.executeBatch(lp);
        Test.stopTest();

        // Verify results
        List<Lead> updatedLeads = [
            SELECT LeadSource FROM Lead
        ];

        for (Lead l : updatedLeads) {
            System.assertEquals('Dreamforce', l.LeadSource);
        }
    }
}