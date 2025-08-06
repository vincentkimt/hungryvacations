global class ScheduleBatchAccFieldUpdate implements Schedulable {
    global void execute(SchedulableContext sc)
    {
        
        detele_Timelines__mdt[] deleteTime = [Select MasterLabel,Object__c from detele_Timelines__mdt];
        Set<String> deleteTimeObj = new Set<String>();
        for(detele_Timelines__mdt record:deleteTime) {
            deleteTimeObj.add(record.Object__c);
            System.debug('object names--'+record.Object__c);
        }
        
        if(deleteTimeObj.size()>0){
            for(String objName:deleteTimeObj){
            	System.debug('Running for::--'+objName);
                appendAccName an = new appendAccName(objName);
                Id JobId = Database.ExecuteBatch(an);
            }
        }
    }
    
}