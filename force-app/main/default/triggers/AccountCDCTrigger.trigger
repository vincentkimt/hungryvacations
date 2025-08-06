trigger AccountCDCTrigger on AccountChangeEvent (after insert) {

    InitiateFlowFromCDC flowCaller = new InitiateFlowFromCDC();
    
    for (AccountChangeEvent event : Trigger.New)
    {
        EventBus.ChangeEventHeader header = event.ChangeEventHeader;
        
        flowCaller.runFlow('CDC_Triggered_Flow', header, event);    
    }
    
    Contact con = [Select id,Description from Contact where ID=:'0036F00004AW6GbQAL'];
    con.Description='the trigger has run';
    update con;
}