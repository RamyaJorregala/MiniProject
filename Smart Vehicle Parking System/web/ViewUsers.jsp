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
                                PreparedStatement ps=con.prepareStatement("select * from user");
                                ResultSet result=ps.executeQuery();
                                %>
                                <table align="center" width="700" height="200" border="1">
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


  

                                    <td align="center">USERNAME</td>
                                        <td align="center">EMAIL</td>
                                        <td align="center">MOBILE NO</td>
                                        <td align="center">ADDRESS</td>
                                        <td align="center">GENDER</td>
                                        <td align="center">DELETE</td>
                                        <td align="center">STATUS</td>
                                    </tr>
                                    <%
                                while(result.next())
                                {
                                    String uname=result.getString(1);
                                    String email=result.getString(3);
                                    String mobno=result.getString(4);
                                    String address=result.getString(5);
                                    String gender=result.getString(6);
                                    String status=result.getString(7);
                                    
                                    %>
                                    <tr style="background-color: white">
                                       
                                        <td align="center"><%=uname%></td>
                                        <td align="center"><%=email%></td>
                                        <td align="center"><%=mobno%></td>
                                        <td align="center"><%=address%></td>
                                        <td align="center"><%=gender%></td>
                                        <td align="center"><a href="DeleteUser.jsp?name=<%=uname%>" style="background-color: pink"> <i class="fas fa-trash-alt"></i></a></td>
                                    <%
                                    if(status.equalsIgnoreCase("Waiting"))
                                            {%>
                                            <td align="center"><a href="ActivateUserAccount.jsp?name=<%=uname%>&&email=<%=email%>" style="background-color: pink"> ACTIVATE</a></td>
                                             <%
                                             }else
{
%><td align="center"><a href="DeactivateUserAccount.jsp?<%=uname%>" style="background-color: pink">DE-ACTIVATE</a></td>
                                    <%}%></tr>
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
                        &copy; <a class="border-bottom" href="#">2025</a>, All Rights Reserved.

                        <!--/*** This template is free as long as you keep the footer author?s credit link/attribution link/backlink. If you'd like to use the template without the footer author?s credit link/attribution link/backlink, you can purchase the Credit Removal License from "https://htmlcodex.com/credit-removal". Thank you for your support. ***/-->
                        Designed By A8 Team<a class="border-bottom" href="https://htmlcodex.com"></a>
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