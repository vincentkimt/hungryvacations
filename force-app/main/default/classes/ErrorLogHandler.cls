public class ErrorLogHandler {
 public static Boolean isActive = true;
    
    
    
    public static void LogException(Exception exceptionobj)
    {
        LogException(exceptionobj,'');
    }
    
    public static void LogException(Exception exceptionObj,string relatedToId)
    {
        try{
   
        String stackTrace = exceptionobj.getStackTraceString().substringBefore('\n');
        String className = stackTrace.substringAfter('.').substringBefore('.'); 
        String methodName = stackTrace.substringBefore(':').substringAfter(className).substringAfter('.');
        
        //Governer Limit of executingQuery 
        String QueryLimit = '1. SOQL Queries used / SOQL Queries allowed: ' + Limits.getQueries() + '/' + Limits.getLimitQueries();
        String DMLimit = '2. Number of records queried so far /  Number allowed: ' + Limits.getDmlRows() + '/' + Limits.getLimitDmlRows();
        String DMLStat = '3. Number of DML statements used so far / Number allowed: ' +  Limits.getDmlStatements() + '/' + Limits.getLimitDmlStatements();   
        String CPUT = '4. Amount of CPU time (in ms) used so far / CPU usage time (in ms) allowed: ' + Limits.getCpuTime() + '/' + Limits.getLimitCpuTime();
        
        //Log information in object
        Error_Log__c ErrorLogObj = new Error_Log__c();
        ErrorLogObj.Govt_Limit_in_Executing_Code__c = String.format('{0}\n{1}\n{2}\n{3}',new List<String>{QueryLimit, DMLimit,DMLStat,CPUT});
        errorlogobj.Exception_Message__c = exceptionobj.getMessage();
        errorlogobj.Exception_Type__c = exceptionobj.getTypeName();
        errorlogobj.Line_Number__c = exceptionobj.getLineNumber();
        errorlogobj.Stack_Trace__c = exceptionobj.getStackTraceString();
        errorlogobj.Method_Name__c=methodName;
        errorlogobj.Class_Name__c=className;
        if(isActive){    
            Database.insert(errorlogobj);
        }
       
        }catch (Exception e) {
        }             
    } 
    
    public static void LogExceptionWithoutCallout(String errorMessage, string SourceClass, String methodName)
    {
        SavePoint objSP = Database.setSavepoint();
        try{
          
            Error_Log__c ErrorLogObj = new Error_Log__c();
            errorlogobj.Exception_Message__c = errorMessage;
            errorlogobj.Exception_Type__c = 'DML Exception';
            errorlogobj.Method_Name__c= methodName;
            errorlogobj.Class_Name__c= SourceClass;
            Database.insert(errorlogobj);
        }catch (Exception e) {
            ErrorLogHandler.LogException(e);
            Database.rollback(objSP);
        }
    }
    
    public static void testingAccess(){
          Case cas=new Case();
            cas.Subject='testcase123';
            cas.Comments='testing a case';
            cas.Status='New';
            cas.Origin='Phone';
            cas.Priority='High';
        	cas.OwnerId=UserInfo.getUserId();
            insert cas;
        String casId=cas.Id;
     
        Case case2=[SELECT ID,Priority FROM CASE WHERE ID=:casId WITH USER_MODE];
			 System.debug('case2---'+case2.Id);
            System.debug('case2...Priority---'+case2.Priority);
            case2.Priority='Low';
            
            update case2;
            Case case3=[SELECT ID,Priority FROM CASE WHERE ID=:casId];
            System.debug('case3---'+case3.Priority);
        
    }

}