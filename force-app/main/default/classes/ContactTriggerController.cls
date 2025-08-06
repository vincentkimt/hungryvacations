public class ContactTriggerController {

    
    public static void updateDescription(List<Contact> conList){
        
        for(Contact con : conList){
            
            con.Description='adding some description here';
        }
        
    }
    
    
      public static void updateDescriptionBeforeUpdate(List<Contact> contList,Map<Id,Contact> oldMap){
        
          for(Contact con:contList){
              if(con.description != null && oldMap.get(con.Id).description != con.Description){
                 
                 // con.Description = con.Description + ' Changed by ' +UserInfo.getName();
                  
              }
          }
          
          
          
        
    }
}