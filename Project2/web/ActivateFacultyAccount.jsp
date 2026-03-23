
<%@page import="Alerts.SendMail"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
 <%
                         try
                         {
                             String uname=request.getParameter("name");
                             String email=request.getParameter("email");
                             String name=request.getQueryString();
                             Class.forName("com.mysql.jdbc.Driver");
                             Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/kitsw", "root", "root");
                             PreparedStatement ps=con.prepareStatement("update faculties set status='Approved'  where username=?  and status='Waiting'");
                            ps.setString(1, uname);
                            int result=ps.executeUpdate();
                            if(result==1)
                            {  
                                new SendMail().secretMail("Your Account is activated successfully", "vadde.seetha@gmail.com",email);
                                %>
                                 <script>alert('Activated Successfully!'); 
                                 window.location.href = "ViewFaculties.jsp";
                                 </script> 
                                <%
                            }
                            else
                            {
                                response.sendRedirect("ViewFaculties.jsp?message=failure");
                            }
                            ps.close();
                            con.close();
                            
                         }
                         catch(Exception ex)
                         {
                             ex.printStackTrace();
                         }
                         %>