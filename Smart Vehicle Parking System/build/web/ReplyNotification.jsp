<%@page import="java.sql.*"%>
<%@page import="javax.sql.*"%>
<html>
    <body>
        <%
             try
        {
            
            String nid=request.getParameter("nid");
           String reply=request.getParameter("reply");
           
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3307/kitsw", "root","root");
            PreparedStatement ps=con.prepareStatement("update notifications set replymessage=?,status='Approved' where notificationid=?");
            ps.setString(1,reply);
        ps.setString(2,nid);
            int result=ps.executeUpdate();
            if(result==1)
            {
                    response.sendRedirect("Notifications.jsp?message=success");
            }
            else
            {
                 response.sendRedirect("Notifications.jsp?message=fail");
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