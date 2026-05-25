public class ListClass 
{
    public static void myMethod()
    {
        //Creating a List collection
        //list<dataType> Name = new list<dataType>();
        list<Integer> l1 = new list<Integer>();
        
        //Adding Values to the list
        l1.Add(2);
        l1.Add(2);
        l1.Add(4);
        //Initializing and adding values together
        list<Integer> l2 = new list<Integer>{4,6,8,9};
        
        system.debug('list values are ' + l1);
        system.debug('list values are ' + l2);
    }

}