<%@page import="java.sql.*"%>
<%@page import="javax.sql.*"%>
<html>
    <body>
        <%
             try
        {
            
            String name=request.getParameter("name");
            String password=request.getParameter("password");
            String email=request.getParameter("email");
            String dept=request.getParameter("dept");
           
            Class.forName("com.mysql.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/kitsw", "root","root");
            PreparedStatement ps=con.prepareStatement("update student set password=? where uname=?");
              
            ps.setString(1,password);
             ps.setString(2, name);
           
            int result=ps.executeUpdate();
            if(result==1)
            {
                    response.sendRedirect("UpdateStdProfile.jsp?message=success");
            }
            else
            {
                 response.sendRedirect("UpdateStdProfile.jsp?message=fail");
            }
            
            
            
            
            ps.close();
            con.close();
        }
        catch(Exception ex)
        {
            ex.printStackTrace();
        }
    
            
            %>
    </body>
</html>