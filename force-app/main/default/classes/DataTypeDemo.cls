public class DataTypeDemo {
   /* public DataTypeDemo(){ // this is constructor ... it will be called automatically when we create a instance in anonymous window. 
        System.debug('Hello I Am Contructor.');
    }*/
    Boolean b; // primitive variable
    public void MethodDemo(){
       /* b = true;
        system.debug('Hello I Am Method.');
        system.debug('b ='+b);*/
       /* Account acc = new Account();
        acc.Name = 'Test';
        acc.Phone = '1234556';
        System.debug('Account ='+acc);*/
        /*List<String>strList = new List<String>();
        strList.add('A');
        strList.add('B');
        System.debug('List Contains :'+ strList);*/
        /*List<Account> accList = [SELECT Id, Name FROM Account LIMIT 2];
        System.debug('accList = '+ accList);*/
        Map<String,String> demoMap= new Map<String,String>();
        demoMap.put('1','First');
        demoMap.put('2','Second');
        System.debug('demoMap = '+demoMap);
            
    }
}