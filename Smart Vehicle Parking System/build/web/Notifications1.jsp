<%@page import="java.security.SecureRandom"%>
<%@page import="java.util.Date"%>
<%@page import="java.sql.*"%>
<%@page import="javax.sql.*"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <title>VEHICLE PARKING</title>
    <meta content="width=device-width, initial-scale=1.0" name="viewport">
    <meta content="" name="keywords">
    <meta content="" name="description">

    <!-- Favicon -->
    <link href="img/favicon.ico" rel="icon">

    <!-- Google Web Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Barlow:wght@600;700&family=Ubuntu:wght@400;500&display=swap" rel="stylesheet"> 

    <!-- Icon Font Stylesheet -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.10.0/css/all.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.4.1/font/bootstrap-icons.css" rel="stylesheet">

    <!-- Libraries Stylesheet -->
    <link href="lib/animate/animate.min.css" rel="stylesheet">
    <link href="lib/owlcarousel/assets/owl.carousel.min.css" rel="stylesheet">
    <link href="lib/tempusdominus/css/tempusdominus-bootstrap-4.min.css" rel="stylesheet" />

    <!-- Customized Bootstrap Stylesheet -->
    <link href="css/bootstrap.min.css" rel="stylesheet">

    <!-- Template Stylesheet -->
    <link href="css/style.css" rel="stylesheet">
</head>

<body>
    <!-- Spinner Start -->
    <div id="spinner" class="show bg-white position-fixed translate-middle w-100 vh-100 top-50 start-50 d-flex align-items-center justify-content-center">
        <div class="spinner-border text-primary" style="width: 3rem; height: 3rem;" role="status">
            <span class="sr-only">Loading...</span>
        </div>
    </div>
    <!-- Spinner End -->


    <!-- Topbar Start -->
    
    <!-- Topbar End -->


    <!-- Navbar Start -->
    <nav class="navbar navbar-expand-lg bg-white navbar-light shadow sticky-top p-0">
        <a href="index.html" class="navbar-brand d-flex align-items-center px-4 px-lg-5">
            <h2 class="m-0 text-primary"><i class="fa fa-car me-3"></i>VEHICLE PARKING</h2>
        </a>
        <button type="button" class="navbar-toggler me-4" data-bs-toggle="collapse" data-bs-target="#navbarCollapse">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarCollapse">
            <div class="navbar-nav ms-auto p-4 p-lg-0">
                 <a href="UserHome.html" class="nav-item nav-link active">Home</a>
                <a href="VehicleParkingBooking.html" class="nav-item nav-link">Vehicle Parking Booking</a>
                <a href="ViewBookings1.jsp" class="nav-item nav-link">View Bookings</a>
                 <a href="ViewSlotAvailability.jsp" class="nav-item nav-link">View Slot Availability</a>
                <a href="Notifications1.jsp" class="nav-item nav-link">Notifications</a>
                <a href="ChangePassword.jsp" class="nav-item nav-link">Change Password</a>
                <a href="Admin.html" class="nav-item nav-link active">LogOut</a>
                
            </div>
            
        </div>
    </nav>
    <!-- Navbar End -->


    <!-- Page Header Start -->
    <%
    String username=(String)session.getAttribute("username");
    
    %>
    
    
    
                        <form action="NotificationAction.jsp" method="post">
                            
                            <h2 align="center">Notification Form</h2>
                            <table align="center" >
                               
                                <tr>
                            <%
                            SecureRandom secureRandom = new SecureRandom();
                            int randomNumber = secureRandom.nextInt(100);
                            
                            %>
                                        <td>NOTIFICATION ID</td>
                                        <td> <input type="text" name="nid" value="<%=randomNumber%>" readonly></td>
                                            
                            </tr>
                            
                                <tr>
                            
                                        <td>NAME</td>
                                        <td> <input type="text" name="name" value="<%=username%>" readonly></td>
                                       
                                   
                            </tr>
                            
                                <tr>
                            
                                        <td>VEHICLE NUMBER</td>
                                        <td> <input type="text" name="vno" placeholder="Your Vehicle Number"></td>
                                    
                            </tr>
                            <tr>
                            
                                        <td>SUBJECT</td>
                                        <td> <input type="text" name="subject" placeholder="Your Subject"></td>
                                    
                            </tr>
                            
                                <tr>
                           
                                        <td>MESSAGE</td>
                                        <td>  <textarea rows="5" name="msg" cols="15" placeholder="Enter your message"></textarea></td>
                                       
                                
                            </tr>
                            <tr>
                           <%
                           Date today=new Date();
                           %>
                                        <td>DATE</td>
                                        <td> <input type="text" name="date" value="<%=today%>" readonly></td>
                                       
                                
                            </tr>
                            
                            <br><br>
                            <tr>
                                
                                <td>
                                    
                                </td>
                                <td><button style="background-color: red; color: white; padding: 10px 20px; border-radius: 5px;">
  SEND
</button>
</td>                                
                                </tr>
                            </table>
                                        <%
                            try
                            {
                                Class.forName("com.mysql.cj.jdbc.Driver");
                                Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3307/kitsw", "root", "root");
                                PreparedStatement ps=con.prepareStatement("select notificationid,message,replymessage from notifications");
                                ResultSet result=ps.executeQuery();
                                %>
                                <table align="center" width="400" height="100" border="1">
 
                                    <tr style="background-color: red;color:  white">
                                        <style>
  td, th {
    padding: 8px;
    border-bottom: 1px solid gray; /* Horizontal line under each row */
  }
  td, th {
    padding: 8px;
  }

  td + td, th + th {
    border-left: 1px solid graytext;  /* Line only between columns */
  }
</style>
                                    <td align="center">NOTIFICATION ID</td>
                                        <td align="center">MESSAGE</td>
                                        <td align="center">REPLY</td>
                                        
                                    </tr>
                                    <div style="margin-bottom: 100px"></div>
                                    <%
                                while(result.next())
                                {
                        String nid = result.getString("notificationid");
                        String message = result.getString("message");
                        String replymessage = result.getString("replymessage");
                                    
                                    %>
                                    <tr style="background-color: white">
                                        <td align="center"><%=nid%></td>
                                        <td align="center"><%=message%></td>
                                        <td align="center"><%=replymessage%></td>
                                    </tr>
                                <%}
                                %>
                    </table>
                    <%
                        result.close();
                        ps.close();
                        con.close();
                            }

                            catch(Exception ex)
                            {
                                ex.printStackTrace();
                            }
%>
                    
                                       
                    
                        </form>
                                        
                                        
                                        
                                       
    
                        
    <!-- Contact End -->


    <!-- Footer Start -->
    <div style="margin-bottom: 200px"></div>
    
        <div class="container">
            <div class="copyright">
                <div class="row">
                    <div class="col-md-6 text-center text-md-start mb-3 mb-md-0">
                        &copy; <a class="border-bottom" href="#">2025</a>, All Rights Reserved.

                        <!--/*** This template is free as long as you keep the footer author?s credit link/attribution link/backlink. If you'd like to use the template without the footer author?s credit link/attribution link/backlink, you can purchase the Credit Removal License from "https://htmlcodex.com/credit-removal". Thank you for your support. ***/-->
                        Designed By A8 Team<a class="border-bottom" href="https://htmlcodex.com">HTML Codex</a>
                    </div>
                    <div class="col-md-6 text-center text-md-end">
                        <div class="footer-menu">
                            <a href="">Home</a>
                            <a href="">Cookies</a>
                            <a href="">Help</a>
                            <a href="">FQAs</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Footer End -->


    <!-- Back to Top -->
    <a href="#" class="btn btn-lg btn-primary btn-lg-square back-to-top"><i class="bi bi-arrow-up"></i></a>


    <!-- JavaScript Libraries -->
    <script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="lib/wow/wow.min.js"></script>
    <script src="lib/easing/easing.min.js"></script>
    <script src="lib/waypoints/waypoints.min.js"></script>
    <script src="lib/counterup/counterup.min.js"></script>
    <script src="lib/owlcarousel/owl.carousel.min.js"></script>
    <script src="lib/tempusdominus/js/moment.min.js"></script>
    <script src="lib/tempusdominus/js/moment-timezone.min.js"></script>
    <script src="lib/tempusdominus/js/tempusdominus-bootstrap-4.min.js"></script>

    <!-- Template Javascript -->
    <script src="js/main.js"></script>
</body>

</html>