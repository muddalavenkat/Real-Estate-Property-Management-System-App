public with sharing class PropertyController {

    @AuraEnabled(cacheable=true)
    public static List<Property__c> getProperties(
        Integer pageSize,
        Integer pageNumber,
        Decimal minPrice,
        Decimal maxPrice,
        String propertyStatus
    ) {

        Integer offsetValue = (pageNumber - 1) * pageSize;

        String query =
            'SELECT Id, Name, City__c, State__c, Rent__c, ' +
            'Status__c, Type__c ' +
            'FROM Property__c WHERE Id != null';

        // Price Filters
        if(minPrice != null) {
            query += ' AND Rent__c >= :minPrice';
        }

        if(maxPrice != null) {
            query += ' AND Rent__c <= :maxPrice';
        }

        // Status Filter
        if(propertyStatus != null &&
           propertyStatus != '') {

            query += ' AND Status__c = :propertyStatus';
        }

        query += ' LIMIT :pageSize OFFSET :offsetValue';

        return Database.query(query);
    }
}