trigger HelloWorldTrigger on Account (before insert) 
{
    for(account a : trigger.New)
    {
        a.Description = 'New Description';
    }

}