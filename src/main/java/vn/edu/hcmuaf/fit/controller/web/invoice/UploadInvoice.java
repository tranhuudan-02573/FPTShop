package vn.edu.hcmuaf.fit.controller.web.invoice;

import com.google.gson.Gson;
import org.bouncycastle.asn1.x509.SubjectPublicKeyInfo;
import org.bouncycastle.jce.provider.BouncyCastleProvider;
import org.bouncycastle.openssl.PEMException;
import org.bouncycastle.openssl.PEMParser;
import org.bouncycastle.openssl.jcajce.JcaPEMKeyConverter;
import org.bouncycastle.pkcs.PKCS10CertificationRequest;
import vn.edu.hcmuaf.fit.api.bills.Bill;
import vn.edu.hcmuaf.fit.api.bills.BillDAO;
import vn.edu.hcmuaf.fit.api.cer.CerDAO;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.constant.Certificate;
import vn.edu.hcmuaf.fit.helper.pdf.PDFChecker;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.*;
import java.nio.file.Paths;
import java.security.PublicKey;
import java.security.Security;
import java.sql.Timestamp;

@WebServlet(name = "UploadInvoice_Servlet", value = "/upload-invoice")
@MultipartConfig(maxFileSize = 16177215)
public class UploadInvoice extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        BouncyCastleProvider provider = new BouncyCastleProvider();
        Security.addProvider(provider);

        User user = (User) SessionUntil.get(request, "USER");
        if (user != null) {
            Part filePart = request.getPart("file");

            if (filePart != null) {
                try (InputStream fileInputStream = filePart.getInputStream()) {
                    byte[] pdfBytes = readInputStream(fileInputStream);

                    try (ByteArrayInputStream inputStream = new ByteArrayInputStream(pdfBytes);
                         ByteArrayInputStream inputStreamTemp = new ByteArrayInputStream(pdfBytes)) {

                        PublicKey publicKey = getPublicKeyFromCertificate(user.getId());

                        boolean verificationResult = PDFChecker.checkDigitalSignPDF(inputStream, "shop_phone", publicKey);
                        String verifyComment = verificationResult ? "Verify is success!" : "Verify is fail! Re-again";

                        if (verificationResult) {
                            saveBill(user.getId(), inputStreamTemp);
                        }

                        sendResponse(response, verifyComment);
                    }
                }
            }
        }
    }

    private byte[] readInputStream(InputStream inputStream) throws IOException {
        ByteArrayOutputStream resultOutputStream = new ByteArrayOutputStream();
        byte[] buffer = new byte[1024];
        int bytesRead;
        while ((bytesRead = inputStream.read(buffer)) != -1) {
            resultOutputStream.write(buffer, 0, bytesRead);
        }
        return resultOutputStream.toByteArray();
    }

    private PublicKey getPublicKeyFromCertificate(int userId) throws IOException {
        InputStream certificateInputStream = CerDAO.getInstance().getCertificateByStatus(userId, Certificate.SELECTED.getQuery()).get(0).getData();

        try (Reader pemReader = new BufferedReader(new InputStreamReader(certificateInputStream));
             PEMParser pemParser = new PEMParser(pemReader)) {

            PKCS10CertificationRequest csr = (PKCS10CertificationRequest) pemParser.readObject();
            SubjectPublicKeyInfo pkInfo = csr.getSubjectPublicKeyInfo();
            JcaPEMKeyConverter converter = new JcaPEMKeyConverter();

            return converter.getPublicKey(pkInfo);
        }
    }

    private void saveBill(Integer user, InputStream inputStream) {
        Bill bill = new Bill();
        bill.setUserId(user);
        bill.setData(inputStream);
        Timestamp timestamp = new Timestamp(System.currentTimeMillis());
        bill.setTimestamp(timestamp.getTime());
        BillDAO.getInstance().save(bill);
    }

    private void sendResponse(HttpServletResponse response, String verifyComment) throws IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("utf-8");
        String json = new Gson().toJson(verifyComment);
        try (PrintWriter out = response.getWriter()) {
            out.println(json);
        }
    }
}

