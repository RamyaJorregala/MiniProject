<%@page import="java.sql.*"%>
<%@page import="javax.sql.*"%>
<html>
    <body>
        <%
             try
        {
            
            String name=request.getParameter("name");
            String subject=request.getParameter("subject");
            String marks=request.getParameter("marks");
           
            Class.forName("com.mysql.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/kitsw", "root","root");
            PreparedStatement ps=con.prepareStatement("insert into studentmarks values(?,?,?)");
              
            ps.setString(1, name);
             ps.setString(2, subject);
            ps.setInt(3,Integer.parseInt(marks));
            int result=ps.executeUpdate();
            if(result==1)
            {
                    response.sendRedirect("UploadMarks.jsp?message=success");
            }
            else
            {
                 response.sendRedirect("UploadMarks.jsp?message=fail");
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