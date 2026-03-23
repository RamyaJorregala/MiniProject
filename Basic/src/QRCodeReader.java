import com.google.zxing.BinaryBitmap;
import com.google.zxing.MultiFormatReader;
import com.google.zxing.NotFoundException;
import com.google.zxing.Result;
import com.google.zxing.client.j2se.BufferedImageLuminanceSource;
import com.google.zxing.common.HybridBinarizer;
import javax.imageio.ImageIO;
import java.io.FileInputStream;
import java.io.IOException;

public class QRCodeReader {


    public static void main(String[] args) {
        String filePath = "personalqr.png";

        try {
            FileInputStream fileInputStream = new FileInputStream(filePath);
        BufferedImageLuminanceSource imageSource = new BufferedImageLuminanceSource(ImageIO.read(fileInputStream));
        BinaryBitmap bitmap = new BinaryBitmap(new HybridBinarizer(imageSource));
        Result qrCodeData = new MultiFormatReader().decode(bitmap);
            System.out.println("QR Code data: " + qrCodeData);
        } catch (IOException e) {
            System.err.println("Error reading QR code image: " + e.getMessage());
        } catch(NotFoundException e) {
            System.err.println("QR Code not found in the image: " + e.getMessage());
        }
    }
}