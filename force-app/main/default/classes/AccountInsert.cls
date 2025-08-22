public class AccountInsert {
    
    public static void createAccount(String accountName) {
        
        Account newAccount = new Account();
        newAccount.Name = accountName;
        
        insert newAccount;
    }
    
}