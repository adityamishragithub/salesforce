public class ProjectTriggerService {
    
    public static void createProject(List<Project__c> projectList){
        for(Project__c pro : projectList){
            Id cId = pro.Client__c;
            Integer total = [SELECT Count() FROM Project__c WHERE Status__c='Active' AND Client__c=:cId];
            
            if((pro.Status__c=='Active') && (total>=1)){
                pro.addError('Error:Active project can not more than one');
            }
            
            
        }
    }
    public static void updateProject(List<Project__c>projectList){
        for(Project__c pro : projectList){
            if(pro.Status__c=='Completed'&& pro.Completion_date__c == Null){
                pro.addError('Fill the completion date!!');
            }
        }
        
    }
    
}