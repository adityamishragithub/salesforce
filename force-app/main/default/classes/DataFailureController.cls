public with sharing class DataFailureController {
    @AuraEnabled(cacheable=true)
    public static List<JobRow> getFailedJobs(
        Date startDate,
        Date endDate,
        List<String> types,
        Integer limitSize
    ) {
        // Date range defaults
        DateTime startDT = (startDate == null
            ? DateTime.now().addDays(-7)
            : DateTime.newInstance(startDate, Time.newInstance(0,0,0,0)));

        DateTime endDT = (endDate == null
            ? DateTime.now()
            : DateTime.newInstance(endDate, Time.newInstance(23,59,59,999)));

        Set<String> allowedTypes = new Set<String>{ 'BatchApex', 'Queueable', 'Future', 'ScheduledApex' };
        Set<String> pickedTypes  = (types == null || types.isEmpty()) ? allowedTypes : new Set<String>(types);
        pickedTypes.retainAll(allowedTypes);

        Integer lim = (limitSize == null || limitSize <= 0 || limitSize > 2000) ? 500 : limitSize;

        List<AsyncApexJob> jobs = [
            SELECT Id,
                   ApexClassId,
                   ApexClass.Name,
                   JobType,
                   Status,
                   NumberOfErrors,
                   ExtendedStatus,
                   CreatedDate,
                   CompletedDate,
                   TotalJobItems,
                   JobItemsProcessed
            FROM AsyncApexJob
            WHERE CreatedDate >= :startDT
              AND CreatedDate <= :endDT
              AND JobType IN :pickedTypes
              AND (Status IN ('Failed','Aborted') OR NumberOfErrors > 0)
            ORDER BY CreatedDate DESC
            LIMIT :lim
        ];

        List<JobRow> rows = new List<JobRow>();
        for (AsyncApexJob j : jobs) {
            rows.add(new JobRow(j));
        }
        return rows;
    }

    public class JobRow {
        @AuraEnabled public Id id;
        @AuraEnabled public String className;
        @AuraEnabled public String jobType;
        @AuraEnabled public String status;
        @AuraEnabled public Integer numberOfErrors;
        @AuraEnabled public String extendedStatus;
        @AuraEnabled public Datetime createdDate;
        @AuraEnabled public Datetime completedDate;
        @AuraEnabled public Integer totalJobItems;
        @AuraEnabled public Integer processed;

        public JobRow(AsyncApexJob j) {
            id = j.Id;
            className = (j.ApexClass == null) ? String.valueOf(j.ApexClassId) : j.ApexClass.Name;
            jobType = String.valueOf(j.JobType);
            status = String.valueOf(j.Status);
            numberOfErrors = (Integer) j.NumberOfErrors;
            extendedStatus = j.ExtendedStatus;
            createdDate = j.CreatedDate;
            completedDate = j.CompletedDate;
            totalJobItems = (Integer) j.TotalJobItems;
            processed = (Integer) j.JobItemsProcessed;
        }
    }
}
