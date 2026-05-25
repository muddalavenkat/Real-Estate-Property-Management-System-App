trigger ClosedOpportunityTrigger on Opportunity (after insert, after update) 
{
    List<Task> taskList = new List<Task>();

    for(Opportunity opp : Trigger.New)
    {
        // For Insert
        if(Trigger.isInsert && opp.StageName == 'Closed Won')
        {
            Task t = new Task(
                Subject = 'Follow Up Test Task',
                WhatId = opp.Id,
                Status = 'Not Started',
                Priority = 'Normal'
            );

            taskList.add(t);
        }

        // For Update
        if(Trigger.isUpdate && 
           opp.StageName == 'Closed Won' &&
           Trigger.oldMap.get(opp.Id).StageName != 'Closed Won')
        {
            Task t = new Task(
                Subject = 'Follow Up Test Task',
                WhatId = opp.Id,
                Status = 'Not Started',
                Priority = 'Normal'
            );

            taskList.add(t);
        }
    }

    if(!taskList.isEmpty())
    {
        insert taskList;
    }
}