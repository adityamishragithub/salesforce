@isTest
public class TestRestrictContactByName {
    @isTest
    static void test(){
        Contact con = new Contact();
        con.LastName = 'INVALIDNAME';
        insert con;
        
    }

}