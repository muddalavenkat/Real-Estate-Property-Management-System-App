public class ContactAndLeadSearch 
{
    public static List<List<sObject>> searchContactsAndLeads(String searchTerm) 
    {

        List<List<sObject>> searchResults = [
            FIND :searchTerm
            IN ALL FIELDS
            RETURNING
                Contact(Id, FirstName, LastName),
                Lead(Id, FirstName, LastName)
        ];

        return searchResults;
    }
}