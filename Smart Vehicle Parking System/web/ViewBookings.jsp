<%@page import="Alerts.SendMail"%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page import="java.time.LocalTime"%>
<%@page import="java.sql.*" %>
<%@page import="javax.sql.*" %>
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
                 <a href="AdminHome.html" class="nav-item nav-link active">Home</a>
                <a href="ViewUsers.jsp" class="nav-item nav-link">View Users</a>
                <a href="ViewBookings.jsp" class="nav-item nav-link">View Bookings</a>
                 <a href="Notifications.jsp" class="nav-item nav-link">Notifications</a>
                <a href="Admin.html" class="nav-item nav-link active">LogOut</a>
                
                
                
            </div>
            
        </div>
    </nav>
    <div style="margin-top: 100px;"></div>

     <%
                            try
                            {
                                Class.forName("com.mysql.cj.jdbc.Driver");
                                Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3307/kitsw", "root", "root");
                                PreparedStatement ps=con.prepareStatement("select * from parkingbooking");
                                ResultSet result=ps.executeQuery();
                                %>
                                <table align="center" width="1000" height="200" border="1">
 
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
                                        <td align="center">QR CODE</td>
                                        <td align="center">RC CARD</td>
                                    <td align="center">BOOKING ID</td>
                                        <td align="center">SLOT NUMBER</td>
                                        <td align="center">VEHICLE NUMBER</td>
                                        <td align="center">VEHICLE MODEL</td>
                                        <td align="center">VEHICLE COLOR</td>
                                        <td align="center">DRIVER NAME</td>
                                        <td align="center">DRIVER CONTACT</td>
                                        <td align="center">DATE</td>
                                        <td align="center">TIME</td>
                                        <td align="center">EXPIRY TIME</td>
                                        <td align="center">PURPOSE</td>
                                        <td align="center">EMAIL</td>
                                        <td align="center">DELETE</td>
                                         <td align="center">STATUS</td>
                                         
                                        
                                    </tr>
                                    <%
                                while(result.next())
                                {
                                    String bid=result.getString(1);
                                    String sno=result.getString(2);
                                    String vno=result.getString(3);
                                    String vmodel=result.getString(4);
                                    String vcolor=result.getString(5);
                                    String dname=result.getString(6);
                                    String dmobno=result.getString(7);
                                    String date=result.getString(8);
                                    String time=result.getString(9);
                                    String exptime=result.getString(10);
                                    String purpose=result.getString(11);
                                    String qr=result.getString(12);
                                    String email=result.getString(13);
                                    String rccard=result.getString(14);
                                 
                                    %>
                                    <tr style="background-color: white">
                                       <td align="center"><input type="image" src="Viewqrcodeimage.jsp?name=<%=bid%>"style="width:100px;height:100px;"></td>
                                       <td align="center"><input type="image" src="ViewRcCard.jsp?name=<%=bid%>"style="width:100px;height:100px;"></td>
                                        <td align="center"><%=bid%></td>
                                        <td align="center"><%=sno%></td>
                                        <td align="center"><%=vno%></td>
                                        <td align="center"><%=vmodel%></td>
                                        <td align="center"><%=vcolor%></td>
                                        <td align="center"><%=dname%></td>
                                        <td align="center"><%=dmobno%></td>
                                        <td align="center"><%=date%></td>
                                        <td align="center"><%=time%></td>
                                        <td align="center"><%=exptime%></td>
                                        <td align="center"><%=purpose%></td>
                                        <td align="center"><%=email%></td>
                                        
                                        <td align="center"><a href="DeleteBooking.jsp?name=<%=bid%>" style="background-color: pink"> <i class="fas fa-trash-alt"></i></a></td>
                                        
                                        <%
                                        
                                        // Get current system time
        LocalTime currentTime = LocalTime.now();

        // Optional: format it as HH:mm:ss
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("HH:mm");
        String formattedTime = currentTime.format(formatter);
        
// Define two times (hours and minutes)
        String[] expirytime=exptime.split(":");
        System.out.println(expirytime[0]);
        String[] presenttime=formattedTime.split(":");
        System.out.println(presenttime);
        LocalTime time1 = LocalTime.of(Integer.parseInt(expirytime[0]), Integer.parseInt(expirytime[1])); // 2:30 PM
        LocalTime time2 = LocalTime.of(Integer.parseInt(presenttime[0]), Integer.parseInt(presenttime[1])); // 4:15 PM
         
        
                                       
        // Compare times
        if (time1.isBefore(time2)) {
            
          String message="Dear customer, your allotted parking time has expired. Kindly proceed to retrieve your vehicle from the designated parking area at your earliest convenience.";
          new SendMail().secretMail(message, "vadde.seetha@gmail.com",email);
          %><td align="center">EXPIRED</td><%
        } else if (time1.isAfter(time2)) {
          %><td align="center">ON PROGRESS</td><%
        } else {
            %><td align="center">EXPIRED</td><%
        }


        
                                        
                                        %>
                                        
                                   
                                    </tr>                                 
                                    <% 
                                }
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
                    
                
            <div style="margin-bottom: 300px;"></div>

    
    <!-- Footer Start -->
    
        <div class="container">
            <div class="copyright">
                <div class="row">
                    <div class="col-md-6 text-center text-md-start mb-3 mb-md-0">
                        &copy; <a class="border-bottom" href="#">Your Site Name</a>, All Right Reserved.

                        <!--/*** This template is free as long as you keep the footer author?s credit link/attribution link/backlink. If you'd like to use the template without the footer author?s credit link/attribution link/backlink, you can purchase the Credit Removal License from "https://htmlcodex.com/credit-removal". Thank you for your support. ***/-->
                        Designed By <a class="border-bottom" href="https://htmlcodex.com">HTML Codex</a>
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