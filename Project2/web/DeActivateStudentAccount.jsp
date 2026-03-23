<%@page import="java.sql.*"%>
<%@page import="javax.sql.*"%>
<html>
    <body>
        <%
             try
        {
            
            String name=request.getQueryString();
           
           
            Class.forName("com.mysql.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/kitsw", "root","root");
            PreparedStatement ps=con.prepareStatement("update student set status='Waiting' where uname=? and status='Approved'");
            ps.setString(1, name);
        
            int result=ps.executeUpdate();
            if(result==1)
            {
                    response.sendRedirect("ViewStudents.jsp?message=success");
            }
            else
            {
                 response.sendRedirect("ViewStudents.jsp?message=fail");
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