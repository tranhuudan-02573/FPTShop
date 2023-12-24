package vn.edu.hcmuaf.fit.api.bills;

import com.google.gson.Gson;
import com.itextpdf.kernel.pdf.PdfDocument;
import com.itextpdf.kernel.pdf.PdfReader;
import com.itextpdf.signatures.CertificateInfo;
import com.itextpdf.signatures.PdfPKCS7;
import com.itextpdf.signatures.SignatureUtil;
import org.bouncycastle.jce.provider.BouncyCastleProvider;
import org.bouncycastle.tsp.TimeStampToken;
import vn.edu.hcmuaf.fit.api.cer.CerDAO;
import vn.edu.hcmuaf.fit.api.orders.Order;
import vn.edu.hcmuaf.fit.api.orders.OrderDAO;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.helper.cer.Cer;
import vn.edu.hcmuaf.fit.helper.cer.MyPairKey;
import vn.edu.hcmuaf.fit.helper.pdf.PDFChecker;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.security.GeneralSecurityException;
import java.security.PublicKey;
import java.security.Security;
import java.security.cert.X509Certificate;
import java.text.SimpleDateFormat;
import java.util.List;


@WebServlet(name = "ViewBillServlet", value = "/api/verify-bill")
public class VerifyAPI extends HttpServlet {
    public static InputStream get(InputStream in) throws IOException {
        if (in.markSupported()) {
            in.reset();
        } else {
            // If mark is not supported, create a new ByteArrayInputStream
            byte[] billBytes = in.readAllBytes();
            in = new ByteArrayInputStream(billBytes);

        }
        return in;
    }


    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        Bill bill = BillDAO.getInstance().getBill(" and id=" + id).get();
//        InputStream cer = CerDAO.getInstance().getCer(" and id=" + bill.getCerId()).get().getPublicKey();
//            PublicKey publicKey = Cer.parsePublicKey(cer);
        boolean verificationResult = PDFChecker.checkDigitalSignPDF(bill.getDataSign(), "sig");
        Gson gson = new Gson();
        String json = gson.toJson(verificationResult);
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write(json);
    }
}
