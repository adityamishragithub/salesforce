global class FollowUpBatch implements Database.Batchable<SObject> {
    List<Lead> leadsToUpdate = new List<Lead>();

    

    global Database.QueryLocator start(Database.BatchableContext BC) {
        return Database.getQueryLocator([
            SELECT Id, Name, OwnerId, LastModifiedDate, Follow_Update_Date__c, 
            Owner.Email, Owner.Name 
            FROM Lead 
            WHERE Status = 'Working - Contacted' 
            AND LastModifiedDate < :System.now().addDays(-7) LIMIT 1
        ]);
    }

    global void execute(Database.BatchableContext BC, List<Lead> leads) {
        

        for (Lead l : leads) {
            l.Follow_Update_Date__c = Date.today().addDays(2);
            leadsToUpdate.add(l);

            /*if (l.Owner.Email != null) {
                Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
                mail.setToAddresses(new String[] { l.Owner.Email });
                mail.setSubject('Follow-Up Date Updated for Lead');
                mail.setPlainTextBody('Dear ' + l.Owner.Name + ',\n\nThe Follow-Up Date for Lead "' + l.Name + '" has been updated to ' + l.Follow_Update_Date__c + '.');
                emailsToSend.add(mail);
            }*/
        }

        if (!leadsToUpdate.isEmpty()) {
            update leadsToUpdate;
        }
    }

    global void finish(Database.BatchableContext BC) {
        List<Messaging.SingleEmailMessage> emailsToSend = new List<Messaging.SingleEmailMessage>();
        for (lead l : leadsToUpdate){
        if (l.Owner.Email != null) {
                Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
                mail.setToAddresses(new String[] { l.Owner.Email });
                mail.setSubject('Follow-Up Date Updated for Lead');
                mail.setPlainTextBody('Dear ' + l.Owner.Name + ',\n\nThe Follow-Up Date for Lead "' + l.Name + '" has been updated to ' + l.Follow_Update_Date__c + '.');
                emailsToSend.add(mail);
            }
        }
        
        if (!emailsToSend.isEmpty()) {
            Messaging.sendEmail(emailsToSend);
        }
    }
}