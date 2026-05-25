// Apex Class
public with sharing class AnimalLocator {

    public static String getAnimalNameById(Integer id) {
        
        Http http = new Http();
        HttpRequest req = new HttpRequest();
        
        req.setEndpoint('https://th-apex-http-callout.herokuapp.com/animals/' + id);
        req.setMethod('GET');
        
        HttpResponse res = http.send(req);
        
        // Deserialize JSON response
        AnimalResponse result = (AnimalResponse) JSON.deserialize(
            res.getBody(),
            AnimalResponse.class
        );
        
        return result.animal.name;
    }
    
    // Wrapper classes for JSON response
    public class AnimalResponse {
        public Animal animal;
    }
    
    public class Animal {
        public Integer id;
        public String name;
        public String eats;
        public String says;
    }
}