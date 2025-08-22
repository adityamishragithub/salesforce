public class ConTriggerHelper {
    public static void afterInsertHelper(List<Contact>conList){
        ConTriggerService.updateAccountandContacts(conList);
    }
    
    public static void afterDeleteHelper(List<Contact>conList){
         ConTriggerService.updateAccountandContacts(conList);
    }
}