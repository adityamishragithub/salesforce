global class ScheduledFollowUpBatch implements Schedulable {
    global void execute(SchedulableContext SC) {
        FollowUpBatch batch = new FollowUpBatch();
        Database.executeBatch(batch, 50);
    }
}