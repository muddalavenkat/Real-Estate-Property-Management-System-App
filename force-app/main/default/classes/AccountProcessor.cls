public class AccountProcessor {

    @future
    public static void countContacts(List<Id> accountIds) {

        // Map to store AccountId → Contact Count
        Map<Id, Integer> contactCountMap = new Map<Id, Integer>();

        // Aggregate query to count contacts per account
        for (AggregateResult ar : [
            SELECT AccountId, COUNT(Id) contactCount
            FROM Contact
            WHERE AccountId IN :accountIds
            GROUP BY AccountId
        ]) {
            contactCountMap.put(
                (Id) ar.get('AccountId'),
                (Integer) ar.get('contactCount')
            );
        }

        // List to update accounts
        List<Account> accountsToUpdate = new List<Account>();

        for (Id accId : accountIds) {
            Integer count = contactCountMap.containsKey(accId) 
                ? contactCountMap.get(accId) 
                : 0;

            accountsToUpdate.add(new Account(
                Id = accId,
                Number_Of_Contacts__c = count
            ));
        }

        if (!accountsToUpdate.isEmpty()) {
            update accountsToUpdate;
        }
    }
}