public class StringListTest {
    // Method to generate a list of formatted strings
    public static List<String> generateStringList(Integer count) {
        List<String> stringList = new List<String>();
        
        // Loop to populate the list with formatted strings
        for (Integer i = 0; i < count; i++) {
            stringList.add('Test ' + i);
        }
        
        return stringList;
    }
}