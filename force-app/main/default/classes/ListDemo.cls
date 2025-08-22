public class ListDemo {
    public void listMethod(){
        List<string>strList = new List<string>();
        List<string>strList2 = new List<string>();
       // set<string> strSet = new set<string>();
        Boolean res;
        
        strList.add('India');
        strList.add('USA');
        strList.add(1,'UK');
        
        res = strList.contains('India');
        /*strList2.add('Australia');
        strList2.addAll(strList);
        
        strSet.add('japan');
        strList2.addAll(strset);*/
        
        strList2= strList.clone();
      
        
        system.debug('strList=>'+strList);
        system.debug('strList2=>'+strList2);
       // strList2.clear();
       // system.debug('strList2=>'+strList2);
        
        
        
    }

}