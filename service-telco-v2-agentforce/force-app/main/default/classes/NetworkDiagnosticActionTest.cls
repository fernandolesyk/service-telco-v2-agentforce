@isTest
private class NetworkDiagnosticActionTest {
    @isTest
    static void testRunDiagnostic() {
        NetworkDiagnosticAction.DiagnosticRequest req = new NetworkDiagnosticAction.DiagnosticRequest();
        req.accountId = '001000000000001AAA';
        
        Test.startTest();
        List<NetworkDiagnosticAction.DiagnosticResult> results = 
            NetworkDiagnosticAction.runDiagnostic(new List<NetworkDiagnosticAction.DiagnosticRequest>{ req });
        Test.stopTest();
        
        System.assertEquals(1, results.size(), 'Should return one diagnostic result');
        System.assertEquals('STATUS_OK_HIGH_USAGE', results[0].statusCode, 'Status code should match');
    }
}