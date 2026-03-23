import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;
import javax.sql.*;
public class StudentLoginServlet extends HttpServlet
{
    public void doGet(HttpServletRequest request,HttpServletResponse response)throws IOException,ServletException
    {
        try
        {
            response.setContentType("text/html");
            PrintWriter pw=response.getWriter();
            String uname=request.getParameter("uname");
            String pwd=request.getParameter("password");
            Class.forName("com.mysql.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/kitsw", "root","root");
            PreparedStatement ps=con.prepareStatement("select * from student where uname=? and password=? and status='Approved'");
            ps.setString(1, uname);
            ps.setString(2, pwd);
    
            ResultSet result=ps.executeQuery();
            if(result.next())
            {
                    RequestDispatcher rd=request.getRequestDispatcher("StudentHome.html");
                    rd.forward(request, response);
            }
            else
            {
                 RequestDispatcher rd=request.getRequestDispatcher("Student.html");
                    rd.forward(request, response);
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