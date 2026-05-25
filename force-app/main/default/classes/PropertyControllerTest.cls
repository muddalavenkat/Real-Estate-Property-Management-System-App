@isTest
public class PropertyControllerTest {

    @testSetup
    static void setupData() {

        List<Property__c> propertyList = new List<Property__c>();

        for(Integer i = 1; i <= 30; i++) {

            propertyList.add(new Property__c(
                Name = 'Property ' + i,
                Status__c = 'Available',
                Type__c = 'Residential',
                Address__c = 'MG Road',
                City__c = 'Bangalore',
                State__c = 'Karnataka',
                Country__c = 'India',
                Postal_Code__c = '560001',
                Rent__c = 25000,
                Furnishing_Status__c = 'Furnished'
            ));
        }

        insert propertyList;
    }

    @isTest
static void testGetProperties() {

    Test.startTest();

    List<Property__c> result =
        PropertyController.getProperties(
            25,
            1,
            10000,
            50000,
            'Available'
        );

    Test.stopTest();

    System.assertNotEquals(
        null,
        result
    );

    System.assert(result.size() > 0);
}

    @isTest
    static void testGetPropertiesWithFilters() {

        Test.startTest();

        List<Property__c> result =
            PropertyController.getProperties(
    25,
    1,
    null,
    null,
    'Available'
            );

        Test.stopTest();

        System.assert(result.size() > 0);
    }
}