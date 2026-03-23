<%@page import="java.sql.*"%>
<%@page import="javax.sql.*"%>
<html>
    <body>
        <%
             try
        {
            
            String name=request.getParameter("uname");
            String oldpassword=request.getParameter("oldpassword");
            String newpassword=request.getParameter("newpassword");
           
           
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3307/kitsw", "root","root");
            PreparedStatement ps=con.prepareStatement("update user set password=? where username=? and password=?" );
              
            ps.setString(1,newpassword);
             ps.setString(2, name);
             ps.setString(3, oldpassword);
           
            int result=ps.executeUpdate();
            if(result==1)
            {
                    response.sendRedirect("ChangePassword.jsp?message=success");
            }
            else
            {
                 response.sendRedirect("ChangePassword.jsp?message=fail");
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