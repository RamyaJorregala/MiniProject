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
           
            Class.forName("com.mysql.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/kitsw", "root","root");
            PreparedStatement ps=con.prepareStatement("update faculties set password=? where username=?");
              
            ps.setString(1,password);
             ps.setString(2, name);
           
            int result=ps.executeUpdate();
            if(result==1)
            {
                    response.sendRedirect("UpdateProfile.jsp?message=success");
            }
            else
            {
                 response.sendRedirect("UpdateProfile.jsp?message=fail");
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