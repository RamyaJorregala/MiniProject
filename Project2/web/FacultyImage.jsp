<%@ page import="java.sql.*"%>
<%@page import="java.io.*" %>  
<%@ page import="java.util.*" %> 
<%	
                try
                {  
                        String uname =request.getQueryString();
	Class.forName("com.mysql.jdbc.Driver");
                        Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/kitsw", "root", "root");	
	PreparedStatement ps=con.prepareStatement("select profilephoto from faculties where username=?");
    	ps.setString(1, uname);
    	ResultSet rs = ps.executeQuery();
    	Blob image = null;
                        byte[ ] imgData = null ;
    	if (rs.next()) 
                        {
                             image = rs.getBlob(1);
                             imgData = image.getBytes(1,(int)image.length());
                         } 
                        // display the image
                        response.setContentType("image/jpg");
                        OutputStream o = response.getOutputStream();
                        o.write(imgData);
                        o.flush();
                        o.close();
                } 
                catch (Exception ex) 
                {
                   ex.printStackTrace();
                    return;
                }

%>

</body>
</html>