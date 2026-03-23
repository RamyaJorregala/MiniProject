import java.io.FileInputStream;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;
import javax.sql.*;
public class BookingRegServlet extends HttpServlet
{
    public void doGet(HttpServletRequest request,HttpServletResponse response)throws IOException,ServletException
    {
        try
        {
            response.setContentType("text/html");
            PrintWriter pw=response.getWriter();
            String uname=request.getParameter("uname");
            String pwd=request.getParameter("password");
            String bid=request.getParameter("bid");
            String sno=request.getParameter("sno");
            
            
            Class.forName("com.mysql.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/kitsw", "root","root");
            PreparedStatement ps=con.prepareStatement("select * from booking where username=? and password=?");
            ps.setString(1, uname);
            ps.setString(2, pwd);
            ResultSet result=ps.executeQuery();
            if(result.next())
            {
                    RequestDispatcher rd=request.getRequestDispatcher("BookingReg.html");
                    rd.forward(request, response);
            }
            else
            {
                PreparedStatement ps1=con.prepareStatement("insert into booking values(?,?,?,?)");
                ps1.setString(1, uname);
                ps1.setString(2, pwd);
                ps1.setString(3,bid);
                ps1.setString(4,sno);
                
                
              
                int result1=ps1.executeUpdate();
                if(result1==1)
                {
                    RequestDispatcher rd=request.getRequestDispatcher("BookingLogin.html");
                    rd.forward(request, response);
                }
                else
                {   RequestDispatcher rd=request.getRequestDispatcher("BookingReg.html");
                    rd.forward(request, response);
                
                }
            }
            
            
            
            
            ps.close();
            con.close();
        }
        catch(Exception ex)
        {
            ex.printStackTrace();
        }
    }
    public void doPost(HttpServletRequest request,HttpServletResponse response)throws IOException,ServletException
    {
        doGet(request,response);
    }
}