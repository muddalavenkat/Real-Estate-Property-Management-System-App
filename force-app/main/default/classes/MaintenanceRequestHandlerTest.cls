@isTest
public class MaintenanceRequestHandlerTest {

    @isTest
    static void testVendorAssignment() {

        // Create Vendors
        Vendor__c vendor1 = new Vendor__c(
            Name = 'Vendor One',
            Assigned_Workload__c = 2
        );

        Vendor__c vendor2 = new Vendor__c(
            Name = 'Vendor Two',
            Assigned_Workload__c = 1
        );

        insert new List<Vendor__c>{ vendor1, vendor2 };

        // Create Property with ALL required fields
        Property__c prop = new Property__c(
            Name = 'Test Property',
            Status__c = 'Available',
            Type__c = 'Residential',
            Address__c = 'MG Road',
            City__c = 'Bangalore',
            State__c = 'Karnataka',
            Country__c = 'India',
            Postal_Code__c = '560001',
            Rent__c = 25000,
            Furnishing_Status__c = 'Furnished'
        );

        insert prop;

        // Create Maintenance Request
        Maintenance_Request__c req = new Maintenance_Request__c(
            Property__c = prop.Id,
            Status__c = 'Open'
        );

        Test.startTest();

        insert req;

        Test.stopTest();

        // Fetch inserted request
        Maintenance_Request__c insertedReq = [
            SELECT Id, Vendor__c
            FROM Maintenance_Request__c
            WHERE Id = :req.Id
        ];

        // Assertion
        System.assertNotEquals(
            null,
            insertedReq.Vendor__c,
            'Vendor should be automatically assigned'
        );

        // Optional validation
        Vendor__c assignedVendor = [
            SELECT Id, Name, Assigned_Workload__c
            FROM Vendor__c
            WHERE Id = :insertedReq.Vendor__c
        ];

        System.assertEquals(
            'Vendor Two',
            assignedVendor.Name,
            'Vendor with least workload should be assigned'
        );
    }
}