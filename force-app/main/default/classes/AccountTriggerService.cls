public class AccountTriggerService {
    public static void updateAccountType(List<Account>accList){
        for(Account acc : accList){
            if(acc.Rating == 'Hot'){
                acc.Type = 'Prospect';
            }
            else if(acc.Rating == 'Warm'){
                acc.Type = 'Customer - Channel';
            }
            if(acc.Rating == 'Cold'){
                acc.Type = 'Technology Partner';
            }
            else{
                acc.Type = 'Other';
            }
        }
    }
    public static void createContact(List<Account>accList){
        List <contact> contactsToInsert = new List<contact>();
        for (Account acc : accList){
            Contact con = new contact();
            con.FirstName = 'Primary';
            con.LastName = acc.Name;
            con.AccountId= acc.Id;
            contactsToInsert.add(con);
            
            
        }
        if (!contactsToInsert.isEmpty()){
            Insert contactsToInsert;
        }
    }
    public static void updateContactWithAccount(List<Account>accList, Map<Id, Account>accMap){
        Set<Id>accountIds;
        for(Account acc : accList){
            Account oldMap = accMap.get(acc.Id);
            if(acc.Industry!=null && acc.Industry!=oldMap.Industry && acc.Industry=='Technology'){
                accountIds.add(acc.Id);
            }
        }
        
        if(!accountIds.isEmpty()){
            System.enqueueJob(new ChangeContactTitleQueueable(accountIds));
        }
        
    }
}