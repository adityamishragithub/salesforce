public class LeadTriggerHelper {
    public static void helperBeforeInsert(list<Lead> leadlist){
        LeadTriggerService.assignLeadsToQueue(leadlist);
    }
    public static void helperAfterInsert(list<Lead> leadlist){
       	LeadTriggerService.createCampaign(leadlist);
        
    }
    public static void helperBeforeUpdate(list<Lead> leadlist){
        
    }
    public static void helperAfterUpdate(list<Lead> leadlist){
    }
}