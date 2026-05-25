public class StringListTest {

    public static List<String> generateStringList(Integer inputNumber) {
        
        List<String> resultList = new List<String>();
        
        for (Integer i = 0; i < inputNumber; i++) {
            resultList.add('Test ' + i);
        }
        
        return resultList;
    }
}