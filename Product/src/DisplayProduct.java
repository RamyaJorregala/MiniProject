import java.sql.*;
import javax.sql.*;
public class DisplayProduct
{
    public static void main(String args[])
    {
        try
        {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/kitsw","root","root");
            PreparedStatement ps=con.prepareStatement("select * from product");
             ResultSet result=ps.executeQuery();
             while(result.next())
             {
                 System.out.println("Product Id is:"+result.getInt(1));
                 System.out.println("Product Name is:"+result.getString(2));
                 System.out.println("Product Price is:"+result.getFloat(3));
                 
             }
             ps.close();
             con.close();
        }
        catch(Exception ex)
        {
            ex.printStackTrace();
        }
    }
}