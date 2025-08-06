trigger ContactTrigger on Contact(before insert, after insert,before update) {

    if(Trigger.isInsert && Trigger.isBefore){//true && true in case a insert operation and before context
     
        System.debug('I am inside before and Insert trigger context');
        
        List<Contact> newContactInformation = new List<Contact>();//variable declared
        
        newContactInformation = Trigger.new;// it will get new contact record and save it in the variable.
        
        for(Contact con : newContactInformation){
            if(con.firstName == null){
                System.debug('First Name left empty');
                //con.FirstName='testing trigger';
                //con.addError('error here');
            }
        }
        
		
        
    }
    
    if(Trigger.isUpdate && Trigger.isBefore){
     System.debug('running this');
        
        List<Candidate__c> candidatecList=new List<Candidate__c>();
        Candidate__c candidateNew = new Candidate__c(Name='10/5new Contact');
        Candidate__c canexisting=[SELECT Id,Name from Candidate__c where Name ='New Name' LIMIT 1];
        canexisting.Name='New Name';
        
        candidatecList.add(candidateNew);
        candidatecList.add(canexisting);
        
        upsert candidatecList;
        
        ContactTriggerController.updateDescriptionBeforeUpdate(Trigger.new,Trigger.oldMap);
    }
    
    
    if(Trigger.isInsert && Trigger.isBefore){
        
        ContactTriggerController.updateDescription(Trigger.new);
    }
}