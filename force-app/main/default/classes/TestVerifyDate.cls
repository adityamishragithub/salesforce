@isTest
public class TestVerifyDate {
    @isTest
    static void test1(){
        Date date1 = VerifyDate.CheckDates(Date.parse('01/05/2025'), Date.parse('20/05/2025'));
        System.assertEquals(Date.parse('20/05/2025'),date1);
    }
    
    @isTest
    static void test2(){
        Date date2 = VerifyDate.CheckDates(Date.parse('01/05/2025'), Date.parse('02/07/2025'));
        System.assertEquals(Date.parse('02/07/2025'),date2);
    }
}