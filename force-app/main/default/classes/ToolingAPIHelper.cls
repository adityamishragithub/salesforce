public with sharing class ToolingAPIHelper {

    public class DeployRequestLite {
        public String Id;
        public String Status;
        public Datetime StartDate;
        public Datetime CompletedDate;
        public Integer NumberTestsTotal;
        public Integer NumberTestsCompleted;
        public Integer NumberComponentErrors;
        public Integer NumberComponentsDeployed;
    }

    public static List<DeployRequestLite> getRecentDeployRequests(String soql) {
        HttpRequest req = new HttpRequest();
        String base = 'callout:MyOrgToolingAPI';
        String endpoint = base + '/services/data/v64.0/tooling/query/?q=' +
            EncodingUtil.urlEncode(soql, 'UTF-8');

        req.setEndpoint(endpoint);
        req.setMethod('GET');
        req.setTimeout(120000);

        Http http = new Http();
        HttpResponse res = http.send(req);

        if (res.getStatusCode() >= 200 && res.getStatusCode() < 300) {
            Map<String, Object> body = (Map<String, Object>) JSON.deserializeUntyped(res.getBody());
            List<Object> records = (List<Object>) body.get('records');

            List<DeployRequestLite> out = new List<DeployRequestLite>();
            for (Object o : records) {
                Map<String, Object> rec = (Map<String, Object>) o;
                DeployRequestLite d = new DeployRequestLite();
                d.Id = (String) rec.get('Id');
                d.Status = (String) rec.get('Status');
                d.StartDate = parseDatetime((String) rec.get('StartDate'));
                d.CompletedDate = parseDatetime((String) rec.get('CompletedDate'));
                d.NumberTestsTotal = rec.get('NumberTestsTotal') == null ? 0 : (Integer) rec.get('NumberTestsTotal');
                d.NumberTestsCompleted = rec.get('NumberTestsCompleted') == null ? 0 : (Integer) rec.get('NumberTestsCompleted');
                d.NumberComponentErrors = rec.get('NumberComponentErrors') == null ? 0 : (Integer) rec.get('NumberComponentErrors');
                d.NumberComponentsDeployed = rec.get('NumberComponentsDeployed') == null ? 0 : (Integer) rec.get('NumberComponentsDeployed');
                out.add(d);
            }
            return out;
        } else {
            throw new AuraHandledException(
                'Tooling API error: ' + res.getStatusCode() + ' - ' + res.getBody()
            );
        }
    }

    private static Datetime parseDatetime(String dtStr) {
        if(String.isBlank(dtStr)) return null;
        try {
            // ISO 8601: 2025-08-18T12:34:56.000Z → remove 'T' and milliseconds
            return Datetime.valueOfGmt(dtStr.replace('T',' ').substring(0,19));
        } catch(Exception e) {
            return null;
        }
    }
}