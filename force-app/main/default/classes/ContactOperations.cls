@RestResource(urlMapping='/api/Contact/*')
global with sharing class ContactOperations {
    
    @HttpGet
    global static Contact getContactRecords() {
        
        RestRequest req = RestContext.request;
        //RestResponse res = RestContext.response;
        String contactEmail = req.requestURI.substring(req.requestURI.lastIndexOf('/')+1);
        Contact conResult = [SELECT Id, Name,Email,Title,Languages__c FROM Contact WHERE Email = :contactEmail Limit 1];
        

        return conResult;
    }
   

    @HttpPost
    global static List<String> createContactRecord(String FirstName,String LastName,String Email ) {
        Contact conRecord = new Contact();
                        List<String> result = new List<String>();

        conRecord.FirstName= FirstName;
        conRecord.LastName=LastName;
        conRecord.Email = Email ;
        insert conRecord;
        result.add('Record Created with ID : '+conRecord.Id);
        return result;
    }
    

      	@HttpDelete
        global static List<String> deleteContactRecords() {
            try{
                List<String> result = new List<String>();
                RestRequest req = RestContext.request;
                RestResponse res = RestContext.response;
                String conId = req.requestURI.substring(req.requestURI.lastIndexOf('/')+1);
                Contact conResult = [SELECT Id FROM Contact WHERE Id = :conId LIMIT 1];
                if(conResult != null){
                    result.add('Record Deleted');
                    delete conResult;
                }
                return result;
            }catch(Exception e){
                ErrorLogHandler.LogException(e);
               List<String> result = new List<String>();
                result.add(e.getMessage());
               return result;

               
                    
                }
        }
}