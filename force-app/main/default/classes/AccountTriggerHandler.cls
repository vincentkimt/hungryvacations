/**
 * TODO:Unit testing, this code is not unit tested. Perform unit testing to make sure nothing is breaking
 * 
 * */

public class AccountTriggerHandler {
    
    public static void setRatingToHot(List<Account> newList){
        
        
        for(Account acc : newList){
            if(acc.Rating == null || acc.Rating == '')
            acc.Rating='Hot';
        }
        // no need to use update or Database.update command, as the Rating = Hot is saved on the record itself before it is saved in database.
        
    }
    
    
    public static void updateRatingToCold(List<Account> listAccount,Map<Id,Account> oldMap){
        
        for(Account acc : listAccount){
            
            Account oldAcc = oldMap.get(acc.Id);
            
            if(acc.Rating != null &&  oldAcc.Rating != acc.Rating){
                acc.Description = 'This Account is ' + acc.Rating;
            }
        }
        
        
        
        
        
    }
    
    public static void updateContactsInactive(List<Account> lstAccount, Map<Id,Account> oldMap){
        
        Set<Id> setOfUniqueAccountId = new Set<Id>();
        
        for(Account newAcc : lstAccount){
            
            Account oldAcc = oldMap.get(newAcc.Id);//to check if the industry value is changed, by comparing the new value to old value.
            
            if(newAcc.Industry != null && newAcc.Industry == 'Utilities'  && oldAcc.Industry != newAcc.Industry){
                
                setOfUniqueAccountId.add(newAcc.Id);
                
            }    
        }
        
        List<Contact> contactList = new List<Contact>();
        contactList = [SELECT Id FROM Contact WHERE AccountId IN:setOfUniqueAccountId];
        
        for(Contact con : contactList){
            con.Status__c='Inactive';
            
        }
        
        
        update contactList;//could be many records , find a better way to handle this.
        
        
    }
    
     public static void updateContactsInactive(List<Account> lstAccount){
        
        Set<Id> setOfUniqueAccountId = new Set<Id>();
        
        for(Account newAcc : lstAccount){
            
            if(newAcc.Industry != null && newAcc.Industry == 'Utilities'){
                
                setOfUniqueAccountId.add(newAcc.Id);
                
            }    
        }
        
        List<Contact> contactList = new List<Contact>();
        contactList = [SELECT Id,Status__c FROM Contact WHERE AccountId IN:setOfUniqueAccountId];
        
        for(Contact con : contactList){
            con.Status__c='Inactive';
            
        }
        
        
        update contactList;//could be many records , find a better way to handle this.
        
        
    }
    
     public static void updateRelatedContactRecords( Map<Id,Account> oldMap){
        
        Set<Id> setOfUniqueAccountId = new Set<Id>();
        
        for(Account accRec : oldMap.values()){
            setOfUniqueAccountId.add(accRec.Id);
        }
        
        List<Contact> contactList = new List<Contact>();
        contactList = [SELECT Id,parentDeleted__c FROM Contact WHERE AccountId IN:setOfUniqueAccountId];
        
        for(Contact con : contactList){
            con.parentDeleted__c=true;
            
        }
        
        
        update contactList;//could be many records , find a better way to handle this.
        
        
    }
    
     public static void accountIsRecovered( list<Account> recoveredAccounts){
            
        List<Account> accList = new List<Account>();
        for(Account recoveredAcc : [SELECT ID,recoveredby__c  from Account where Id IN : recoveredAccounts]){ 
            recoveredAcc.recoveredby__c = UserInfo.getUserId();
            accList.add(recoveredAcc);
        } 
        update accList;
        
        
    }
    
    public static void updateContacts(List<Account> lstAccount, Map<Id,Account> oldMap){
        
        Set<Id> setOfUniqueAccountId = new Set<Id>();
        
        for(Account newAcc : lstAccount){
            
            Account oldAcc = oldMap.get(newAcc.Id);
            
            if(newAcc.Industry != null && newAcc.Industry == 'Utilities'  && oldAcc.Industry != newAcc.Industry){
                
                setOfUniqueAccountId.add(newAcc.Id);
                
            }    
        }
        
        List<Contact> contactList = new List<Contact>();
        contactList = [SELECT Id,Status__c FROM Contact WHERE AccountId IN:setOfUniqueAccountId];//many records
        
        for(Contact con : contactList){
            con.Status__c='Inactive';
            
        }
        
        
        update contactList;//many records 
        
        
    }
     public static void updateAccountToDelete(List<Account> oldAccountList){
        
        
        for(Account acc : oldAccountList){
           acc.deletedBy__c=UserInfo.getUserId();
        }
        // no need to use update or Database.update command, as the Rating = Hot is saved on the record itself before it is saved in database.
        
    }
    
    
}