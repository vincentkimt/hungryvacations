public class searchContactController {
 @AuraEnabled
 public static List < Contact > fetchContact(String searchKeyWord) {
  String searchKey = searchKeyWord + '%';
  List < Contact > returnList = new List < Contact > ();
  List < Contact > lstOfcontact = [select id, FirstName,LastName,Email from contact
                                   where Name LIKE: searchKey LIMIT 500];

  for (Contact con: lstOfcontact) {
   returnList.add(con);
  }
  return returnList;
 }
}