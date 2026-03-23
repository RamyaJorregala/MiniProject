<%@page import="java.sql.*"%>
<%@page import="javax.sql.*"%>
<html>
    <body>
        <%
             try
        {
            
            String name=request.getQueryString();
           
           
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3307/kitsw", "root","root");
            PreparedStatement ps=con.prepareStatement("update user set status='Waiting' where username=? and status='Approved'");
            ps.setString(1, name);
        
            int result=ps.executeUpdate();
            if(result==1)
            {
                    response.sendRedirect("ViewUsers.jsp?message=success");
            }
            else
            {
                 response.sendRedirect("ViewUsers.jsp?message=fail");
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