import java.sql.*;
import javax.sql.*;
public class AddProduct
{
    public static void main(String args[])
    {
        try
        {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/kitsw","root","root");
            PreparedStatement ps=con.prepareStatement("insert into product values(?,?,?)");
            ps.setInt(1,552);
            ps.setString(2,"Lenovo");
            ps.setFloat(3,55000);
             int result=ps.executeUpdate();
             if(result==1)
             {
                 System.out.println("Success");
             }
             else
             {
                 System.out.println("Failure");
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