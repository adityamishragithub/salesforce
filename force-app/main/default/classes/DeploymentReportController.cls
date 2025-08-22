public with sharing class DeploymentReportController {

    public class DeploymentRecord {
        @AuraEnabled public String id;
        @AuraEnabled public String status;
        @AuraEnabled public Datetime startDate;
        @AuraEnabled public Datetime completedDate;
        @AuraEnabled public Integer testsTotal;
        @AuraEnabled public Integer testsCompleted;
        @AuraEnabled public Integer componentErrors;
        @AuraEnabled public Integer componentsDeployed;
    }

    @AuraEnabled(cacheable=true)
    public static List<DeploymentRecord> getDeploymentData(Integer limitSize) {
        Integer lim = (limitSize == null || limitSize <= 0) ? 50 : limitSize;

        String soql = 'SELECT Id, Status, StartDate, CompletedDate, NumberTestsTotal, ' +
                      'NumberTestsCompleted, NumberComponentErrors, NumberComponentsDeployed ' +
                      'FROM DeployRequest ORDER BY StartDate DESC LIMIT ' + lim;

        List<ToolingAPIHelper.DeployRequestLite> tooling =
            ToolingAPIHelper.getRecentDeployRequests(soql);

        List<DeploymentRecord> out = new List<DeploymentRecord>();

        for (ToolingAPIHelper.DeployRequestLite t : tooling) {
            DeploymentRecord dr = new DeploymentRecord();
            dr.id = t.Id;
            dr.status = t.Status;
            dr.startDate = t.StartDate;
            dr.completedDate = t.CompletedDate;
            dr.testsTotal = t.NumberTestsTotal;
            dr.testsCompleted = t.NumberTestsCompleted;
            dr.componentErrors = t.NumberComponentErrors;
            dr.componentsDeployed = t.NumberComponentsDeployed;
            out.add(dr);
        }

        return out;
    }
}