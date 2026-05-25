public class LearnIntegrationApex 
{
    public static void MakeCallOut()
    {	
        //to send request u need http Object
        Http http = new Http();
        HttpRequest req = new httpRequest();//to make a request to the external system we create httpRequest//
        //fro which system i need to make reuquest//
        req.setEndPoint('https://global-warming.org/api/temperature-api');
        //we need to set method to fetch the data fromn the external system so we need to use get method.
        req.setMethod('GET');
        HttpResponse res = http.send(req);
        if(res.getStatusCode() == 200)
        {
            system.debug('Made a callout to External system');
            System.debug(res.getBody());
        }
    }

}