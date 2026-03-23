<%@page import="java.sql.*"%>
<%@page import="javax.sql.*"%>
<html>
    <body>
        <%
             try
        {
            
            String nid=request.getParameter("nid");
            String name=request.getParameter("name");
            String vno=request.getParameter("vno");
            String subject=request.getParameter("subject");
            String msg=request.getParameter("msg");
            String date=request.getParameter("date");
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3307/kitsw", "root","root");
            PreparedStatement ps=con.prepareStatement("select * from notifications where notificationid=? and name=?");
            ps.setString(1, nid);
            ps.setString(2, name);
            ResultSet result=ps.executeQuery();
            if(result.next())
            {
                    RequestDispatcher rd=request.getRequestDispatcher("Notifications1.jsp");
                    rd.forward(request, response);
            }
            else
            {
                PreparedStatement ps1=con.prepareStatement("insert into notifications values(?,?,?,?,?,?,?,?)");
                ps1.setString(1, nid);
                ps1.setString(2, name);
                ps1.setString(3,vno);
                ps1.setString(4,subject);
               ps1.setString(5,msg);
                ps1.setString(6,date);
                 ps1.setString(7,"waiting");
                ps1.setString(8,"waiting");
                
              
                int result1=ps1.executeUpdate();
                if(result1==1)
                {
                    RequestDispatcher rd=request.getRequestDispatcher("Notifications1.jsp");
                    rd.forward(request, response);
                }
                else
                {   RequestDispatcher rd=request.getRequestDispatcher("Notifications1.jsp");
                    rd.forward(request, response);
                
                }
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