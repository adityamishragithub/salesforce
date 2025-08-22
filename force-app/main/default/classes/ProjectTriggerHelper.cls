public class ProjectTriggerHelper {
    public static void helperBeforeInsert(List<Project__c> projectList){
        projectTriggerService.createProject(projectList);
        projectTriggerService.updateProject(projectList);
       
        
    }
    
    public static void helperBeforeUpdate(List<Project__c> projectList, Map<Id,Project__c> oldMap){
        
        projectTriggerService.createProject(projectList);
        projectTriggerService.updateProject(projectList);
    }

}