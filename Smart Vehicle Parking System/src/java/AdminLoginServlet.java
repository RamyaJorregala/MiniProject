import java.io.IOException;
import java.io.PrintWriter;
import static java.lang.System.out;
import javax.servlet.*;
import javax.servlet.http.*;
public class AdminLoginServlet extends HttpServlet
{
    public void doGet(HttpServletRequest request,HttpServletResponse response)throws IOException,ServletException
    {
        try
        {
            response.setContentType("text/html");
            PrintWriter pw=response.getWriter();
            String uname=request.getParameter("uname");
            String pwd=request.getParameter("password");
            if (uname.equalsIgnoreCase("admin") && pwd.equalsIgnoreCase("admin"))
            {
                RequestDispatcher rd=request.getRequestDispatcher("AdminHome.html");
                rd.forward(request, response);
            }
            else
            { 
                RequestDispatcher rd=request.getRequestDispatcher("Admin.html");
                rd.forward(request, response);
                
            }
            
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