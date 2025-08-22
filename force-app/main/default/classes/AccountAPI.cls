@RestResource(urlMapping='/customapi/accounts')
global with sharing class AccountAPI {

    @HttpGet
    global static List<Account> getAccounts() {
        return [SELECT Id, Name FROM Account LIMIT 5];
    }
}