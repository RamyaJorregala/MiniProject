
 <%@page import="java.sql.*"%>
<%@page import="javax.sql.*"%>
<html>
    <body>
        <%
             try
        {
            
            String bookingId=request.getParameter("name");
           
           
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3307/kitsw", "root","root");
            PreparedStatement ps=con.prepareStatement("delete from parkingbooking where bookingid=?");
            ps.setString(1, bookingId);
        
            int result=ps.executeUpdate();
            if(result==1)
            {
                    response.sendRedirect("ViewBookings.jsp?message=success");
            }
            else
            {
                 response.sendRedirect("ViewBookings.jsp?message=fail");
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