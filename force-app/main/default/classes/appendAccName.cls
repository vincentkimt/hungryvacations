Global class appendAccName implements Database.Batchable <SObject>{
    
    private String strObject;
    
    public appendAccName(String strParam) {
        strObject = strParam;
    }
    global Database.QueryLocator start (Database.BatchableContext bc)
    {
        String query = 'Select Name from '+ strObject + 'Limit 100';
        return Database.getQueryLocator(query);
    }
    global void execute(Database.BatchableContext bc, List<sObject> acList)
    {
        System.debug('strObject--'+strObject);
        acList=new List<sObject>();
        /*for(Account ac :acList)
        {
            ac.name = ac.name + ' Testing';
            
        }
        
        update acList;*/
        if(acList.size()>0){
            delete acList;
        }
    }
    
    global void finish(Database.BatchableContext bc)
    {
        System.debug('>>>Finish');
    }
    
}