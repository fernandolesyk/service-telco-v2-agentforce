public with sharing class NetworkDiagnosticAction {
    public class DiagnosticRequest {
        @InvocableVariable(label='Account ID' description='The Salesforce Account ID' required=true)
        public String accountId;
    }
    public class DiagnosticResult {
        @InvocableVariable(label='Diagnostic Status Code' description='Status code from core network')
        public String statusCode;
        @InvocableVariable(label='Diagnostic Message' description='Explanation of status')
        public String statusMessage;
    }
    @InvocableMethod(label='Run Network Diagnostic' description='Simulates querying the Telco Core Network.')
    public static List<DiagnosticResult> runDiagnostic(List<DiagnosticRequest> requests) {
        List<DiagnosticResult> results = new List<DiagnosticResult>();
        for (DiagnosticRequest req : requests) {
            DiagnosticResult result = new DiagnosticResult();
            result.statusCode = 'STATUS_OK_HIGH_USAGE';
            result.statusMessage = 'Modem hardware is responding normally, but connection is saturated due to exceeding 95% bandwidth capacity.';
            results.add(result);
        }
        return results;
    }
}