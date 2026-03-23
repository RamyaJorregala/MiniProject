import java.sql.*;
import javax.sql.*;
public class CreateProduct
{
    public static void main(String args[])
    {
        try
        {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/kitsw","root","root");
            PreparedStatement ps=con.prepareStatement("create table product(pid int,pname varchar(40),price float)");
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