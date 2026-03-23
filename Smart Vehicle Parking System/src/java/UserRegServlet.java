import java.io.FileInputStream;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;
import javax.sql.*;
public class UserRegServlet extends HttpServlet
{
    public void doGet(HttpServletRequest request,HttpServletResponse response)throws IOException,ServletException
    {
        try
        {
            response.setContentType("text/html");
            PrintWriter pw=response.getWriter();
            String uname=request.getParameter("uname");
            String pwd=request.getParameter("password");
            String email=request.getParameter("email");
            String mobno=request.getParameter("mobno");
            String address=request.getParameter("address");
            String gender=request.getParameter("Gender");
            String status="Waiting";
            
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3307/kitsw", "root","root");
            PreparedStatement ps=con.prepareStatement("select * from user where username=? and password=?");
            ps.setString(1, uname);
            ps.setString(2, pwd);
            ResultSet result=ps.executeQuery();
            if(result.next())
            {
                    RequestDispatcher rd=request.getRequestDispatcher("UserReg.html");
                    rd.forward(request, response);
            }
            else
            {
                PreparedStatement ps1=con.prepareStatement("insert into user values(?,?,?,?,?,?,?)");
                ps1.setString(1, uname);
                ps1.setString(2, pwd);
                ps1.setString(3,email);
                ps1.setString(4,mobno);
                ps1.setString(5,address);
                ps1.setString(6,gender);
                ps1.setString(7,status);    
                int result1=ps1.executeUpdate();
                if(result1==1)
                {
                    RequestDispatcher rd=request.getRequestDispatcher("User.html");
                    rd.forward(request, response);
                }
                else
                {   RequestDispatcher rd=request.getRequestDispatcher("UserReg.html");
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