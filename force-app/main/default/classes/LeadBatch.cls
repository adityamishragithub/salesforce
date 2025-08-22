global class LeadBatch implements Database.Batchable<SObject> {

    global Database.QueryLocator start(Database.BatchableContext bc) {
        return Database.getQueryLocator([SELECT Id, Status FROM Lead WHERE Status = 'Open - Not Contacted']);
    }

    global void execute(Database.BatchableContext bc, List<Lead> ld ) {
        for (Lead l : ld) {
            l.Status = 'Working - Contacted';
        }
        update ld;
    }

    global void finish(Database.BatchableContext bc) {
    }
}