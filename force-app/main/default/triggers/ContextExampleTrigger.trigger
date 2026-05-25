trigger ContextExampleTrigger on Account (before insert, after insert, after delete)
{
    if(trigger.isInsert &&  trigger.isBefore)
    	{
       
            /*Process before is insert*/
        }
        else if (trigger.isInsert && trigger.isAfter)
        {
            //process after is insert 
        }
        else if (trigger.isDelete && trigger.isAfter)
        {
            //Process after delete
            
        }
}