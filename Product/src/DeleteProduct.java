import java.sql.*;
import javax.sql.*;
public class DeleteProduct
{
    public static void main(String args[])
    {
        try
        {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/kitsw","root","root");
            PreparedStatement ps=con.prepareStatement("delete from product where pid=?");
            ps.setInt(1, 550);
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