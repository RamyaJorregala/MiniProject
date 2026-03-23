 <%@page import="java.sql.*"%>
<%@page import="javax.sql.*"%>
<html>
    <body>
        <%
             try
        {
            
            String name=request.getParameter("name");
           
           
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3307/kitsw", "root","root");
            PreparedStatement ps=con.prepareStatement("delete from user where username=?");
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