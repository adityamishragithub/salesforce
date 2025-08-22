public with sharing class UserController {
    @AuraEnabled(cacheable=true)
    public static List<User> getAllUsers() {
        // Fetch all active users
        return [SELECT Id, Name FROM User WHERE IsActive = true ORDER BY Name];
    }
}
