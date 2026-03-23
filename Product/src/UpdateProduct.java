import java.sql.*;
import javax.sql.*;
public class UpdateProduct
{
    public static void main(String args[])
    {
        try
        {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/kitsw","root","root");
            PreparedStatement ps=con.prepareStatement("update product set price=? where pid=?");
            ps.setFloat(1, 59000);
            ps.setInt(2, 552);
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