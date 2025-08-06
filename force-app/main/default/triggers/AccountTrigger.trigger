/**
 * TODO:Unit testing, this code is not unit tested. Perform unit testing to make sure nothing is breaking
 * 
 * */
trigger AccountTrigger on Account (before insert,after insert,before update,after update) {//declare here the scenario you would like to implement    
    
    	//Before Events Trigger Logic - just before the record is saved into the database, perform operations inside this condition. 
    	//Ideal for changing values of the record that is going to save, example: if user has not entered Rating field value on account, update it to a default value in trigger.
        if (Trigger.isBefore){

            if(Trigger.isInsert){//if the user perform a New record create operation and the current event is Before, This condition runs.
			 	AccountTriggerHandler.setRatingToHot(Trigger.new);//go to AccountTriggerHandler class and search this method to know underlying logic.
            }

            if(Trigger.isUpdate){//if the user perform update on an existing record and the current event is Before, This condition runs.
       			AccountTriggerHandler.updateRatingToCold(Trigger.new,Trigger.oldMap);//go to AccountTriggerHandler class and search this method to know underlying logic.
            }

            if(Trigger.isDelete){//if the user deletes an existing record and the current event is Before, This condition runs.
                //go to AccountTriggerHandler class and search this method to know underlying logic.
                AccountTriggerHandler.updateAccountToDelete(Trigger.old);//Update the person lookup on account, who deleted this record.
            }
        }

        //After Evetns Trigger Logic - right after the record is saved into the database, perform operations inside this condition.
        //Ideal for doing modification on related object record, example Account has a child object Contact. Do updates on child Contact records.
        if (Trigger.isAfter){

            if(Trigger.isInsert){//if the user perform a New record create operation and the current event is After, This condition runs.
				AccountTriggerHandler.updateContactsInactive(Trigger.new);//go to AccountTriggerHandler class and search this method to know underlying logic.
            }

            if(Trigger.isUpdate){//if the user perform update on an existing record and the current event is After, This condition runs.
     		   AccountTriggerHandler.updateContactsInactive(Trigger.new,Trigger.oldMap);//go to AccountTriggerHandler class and search this method to know underlying logic.
            }

            if(Trigger.isDelete){//if the user deletes an existing record and the current event is After, This condition runs.
                AccountTriggerHandler.updateRelatedContactRecords(Trigger.oldMap);//go to AccountTriggerHandler class and search this method to know underlying logic.
            }

            if(Trigger.isUndelete){//if the user undeletes(recover from recycle bin) an existing record and the current event is After, This condition runs.
                AccountTriggerHandler.accountIsRecovered(Trigger.new);//go to AccountTriggerHandler class and search this method to know underlying logic.
            }
        }
}