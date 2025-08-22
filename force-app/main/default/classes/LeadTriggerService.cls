public class LeadTriggerService {
    
   
    public static void assignLeadsToQueue(List<Lead> leads) {
        Group queue = [SELECT Id FROM Group WHERE Name = 'IssuesWithLowPriority' AND Type = 'Queue' LIMIT 1];

        for (Lead l : leads) {
            if (l.LeadSource == 'Phone Inquiry') {
            l.OwnerId = queue.Id;
            }
        }
    }

        //update leads;
        
    public static void createCampaign(List<Lead> leads) {
        Campaign campaign = [SELECT Id FROM Campaign WHERE Type =  'Trade Show' AND Status = 'Planned' LIMIT 1];
        List<CampaignMember> cmList = new List<CampaignMember>();
        for (Lead l : leads) {
            cmList.add(new CampaignMember(
                LeadId = l.Id,
                CampaignId = campaign.Id,
                Status = 'Sent'
            ));
        }

        insert cmList;
    }
}