<%@page import="java.sql.*"%>
<%@page import="javax.sql.*"%>
<html>
    <body>
        <%
             try
        {
            
            String bid=request.getParameter("bid");
            String exptime=request.getParameter("exptime");
            
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3307/kitsw", "root","root");
            PreparedStatement ps=con.prepareStatement("update parkingbooking set expirytime=? where bookingid=?" );
              
            ps.setString(1,exptime);
             ps.setString(2, bid);
             
           
            int result=ps.executeUpdate();
            if(result==1)
            {
                    response.sendRedirect("ViewBookings1.jsp?message=success");
            }
            else
            {
                 response.sendRedirect("ViewBookings1.jsp?message=fail");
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