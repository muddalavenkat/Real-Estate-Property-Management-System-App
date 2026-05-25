// Test Class
@isTest
private class AnimalLocatorTest {

    @isTest
    static void testGetAnimalNameById() {
        
        // Set mock response
        Test.setMock(HttpCalloutMock.class, new AnimalLocatorMock());
        
        Test.startTest();
        String animalName = AnimalLocator.getAnimalNameById(1);
        Test.stopTest();
        
        System.assertEquals('lion', animalName);
    }
}