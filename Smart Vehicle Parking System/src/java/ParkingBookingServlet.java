import com.google.zxing.BarcodeFormat;
import com.google.zxing.EncodeHintType;
import com.google.zxing.MultiFormatWriter;
import com.google.zxing.client.j2se.MatrixToImageWriter;
import com.google.zxing.common.BitMatrix;
import com.google.zxing.qrcode.decoder.ErrorCorrectionLevel;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;
import java.util.HashMap;
import java.util.Map;
import javax.sql.*;
public class ParkingBookingServlet extends HttpServlet
{
    public void doGet(HttpServletRequest request,HttpServletResponse response)throws IOException,ServletException
    {
        try
        {
            response.setContentType("text/html");
            PrintWriter pw=response.getWriter();
            String bid=request.getParameter("bid");
            String sno=request.getParameter("sno");
            String vno=request.getParameter("vno");
            String vmodel=request.getParameter("vmodel");
            String vcolor=request.getParameter("vcolor");
            String dname=request.getParameter("dname");
            String mbno=request.getParameter("mbno");
            String date=request.getParameter("date");
            String time=request.getParameter("time");
            String exptime=request.getParameter("exptime");
            String purpose=request.getParameter("purpose");
            String photo=request.getParameter("photo");
            String email=request.getParameter("email");
            String rccard=request.getParameter("rccard");
            
            //data that we want to store in the QR code  
String str=bid+sno+vno+vmodel+vcolor+dname+mbno+date+time+exptime+purpose;  
//path where we want to get QR Code  
String path = "C:\\Gallery\\QRImage.png";  
//Encoding charset to be used  
String charset = "UTF-8";  
Map<EncodeHintType, ErrorCorrectionLevel> hashMap = new HashMap<EncodeHintType, ErrorCorrectionLevel>();  
//generates QR code with Low level(L) error correction capability  
hashMap.put(EncodeHintType.ERROR_CORRECTION, ErrorCorrectionLevel.L);  
//invoking the user-defined method that creates the QR code  
BitMatrix matrix = new MultiFormatWriter().encode(new String(str.getBytes(charset), charset), BarcodeFormat.QR_CODE, 200, 200);  
MatrixToImageWriter.writeToFile(matrix, path.substring(path.lastIndexOf('.') + 1), new File(path));  
System.out.println("QR Code created successfully."); 

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3307/kitsw", "root","root");
            PreparedStatement ps=con.prepareStatement("select * from parkingbooking where slotno=? ");
            ps.setString(1,sno);
            ResultSet result=ps.executeQuery();
            if(result.next())
            {
                    RequestDispatcher rd=request.getRequestDispatcher("ParkingBookingForm.html");
                    rd.forward(request, response);
            }
            else
            {
                PreparedStatement ps1=con.prepareStatement("insert into parkingbooking values(?,?,?,?,?,?,?,?,?,?,?,?,?,?)");
            ps1.setString(1,bid);
            ps1.setString(2,sno);
            ps1.setString(3,vno);
            ps1.setString(4,vmodel);
            ps1.setString(5,vcolor);
            ps1.setString(6,dname);
            ps1.setString(7,mbno);
            ps1.setString(8,date);
            ps1.setString(9,time);
            ps1.setString(10,exptime);
            ps1.setString(11,purpose);
            FileInputStream fin=new FileInputStream("C:\\Gallery\\QRImage.png");
            ps1.setBinaryStream(12,fin);
           ps1.setString(13,email);
           FileInputStream fin1=new FileInputStream("C:\\Gallery\\"+rccard);
           ps1.setBinaryStream(14,fin1);
                int result1=ps1.executeUpdate();
                if(result1==1)
                {
                    RequestDispatcher rd=request.getRequestDispatcher("VehicleParkingBooking.html?message=success");
                    rd.forward(request, response);
                }
                else
                {   RequestDispatcher rd=request.getRequestDispatcher("VehicleParkingBooking.html?message=fail");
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
    }
    public void doPost(HttpServletRequest request,HttpServletResponse response)throws IOException,ServletException
    {
        doGet(request,response);
    }
}