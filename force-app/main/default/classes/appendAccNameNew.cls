Global class appendAccNameNew implements Database.Batchable <SObject>{
    
       global final String strObject;

    public appendAccNameNew(String strParam) {
		strObject=strParam;     
    }
    global Database.QueryLocator start (Database.BatchableContext bc)
    {
        String query = 'Select Id from '+ strObject + ' Where delete_this__c=true';
        System.debug(query);
        return Database.getQueryLocator(query);
    }
    global void execute(Database.BatchableContext bc, List<sObject> acList)
    {
        System.debug('strObject--'+strObject);
   
        System.debug('deleting:::::'+acList);
      	
           /*   Id i = a.Id;
sObject q = i.getSobjectType().newSobject(i);
delete q;*/
        
        if(acList.size()>0){
            System.debug('Before deleted');
            delete acList;
            System.debug('After deleted');
        }
    }
    
    global void finish(Database.BatchableContext bc)
    {
        System.debug('>>>Finish');
    }
    
}