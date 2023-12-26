package vn.edu.hcmuaf.fit.api.bills;

import com.amazonaws.util.IOUtils;
import com.google.gson.Gson;
import com.itextpdf.kernel.pdf.PdfDocument;
import com.itextpdf.kernel.pdf.PdfReader;
import com.itextpdf.signatures.CertificateInfo;
import com.itextpdf.signatures.PdfPKCS7;
import com.itextpdf.signatures.SignatureUtil;
import org.bouncycastle.jce.provider.BouncyCastleProvider;
import org.bouncycastle.tsp.TimeStampToken;
import vn.edu.hcmuaf.fit.helper.cer.MyPairKey;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.*;
import java.security.GeneralSecurityException;
import java.security.Security;
import java.security.cert.X509Certificate;
import java.text.SimpleDateFormat;
import java.util.List;
import java.util.Map;

import static vn.edu.hcmuaf.fit.helper.pdf.PDFChecker.verifyPdfSignedIntegrity;

@WebServlet(value = "/api/view-bill")
public class View2API extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        InputStream billInputStream = BillDAO.getInstance().getBill(" and id=" + id).get().getDataSign();
        Map<String, String> stringStringMap = null;
        if (billInputStream != null) {
            try {
                stringStringMap = verifyPdfSignedIntegrity(billInputStream);
            } catch (GeneralSecurityException e) {
                throw new RuntimeException(e);
            }
        }
        response.setContentType("application/json");
        response.setCharacterEncoding("utf-8");
        String json = new Gson().toJson(stringStringMap);
        try (PrintWriter out = response.getWriter()) {
            out.println(json);
        }
    }

    private void handleSignatureInfo(SignatureUtil signUtil, String name, MyPairKey myPairKey, InputStream inputStream) {
        try {
            signUtil.signatureCoversWholeDocument(name);
            signUtil.getRevision(name);
            signUtil.getTotalRevisions();
            PdfPKCS7 pkcs7 = signUtil.readSignatureData(name);
            X509Certificate cert = pkcs7.getSigningCertificate();

            // Lấy thông tin chứng chỉ và đặt nó vào myPairKey
            String info = "---- Certificate info ----\r\n";
            info += "Common Name: " + CertificateInfo.getSubjectFields(cert).getField("CN") + "\r\n";
            info += "Organization Unit: " + CertificateInfo.getSubjectFields(cert).getField("OU") + "\r\n";
            info += "Organization Name: " + CertificateInfo.getSubjectFields(cert).getField("O") + "\r\n";
            info += "Locality Name: " + CertificateInfo.getSubjectFields(cert).getField("L") + "\r\n";
            info += "State Name: " + CertificateInfo.getSubjectFields(cert).getField("ST") + "\r\n";
            info += "Country: " + CertificateInfo.getSubjectFields(cert).getField("C") + "\r\n";
            info += "---- Other info ----\n\r";
            info += "Digest algorithm: " + pkcs7.getHashAlgorithm() + "\r\n";
            info += "Encryption algorithm: " + pkcs7.getEncryptionAlgorithm() + "\r\n";
            info += "Locality: " + pkcs7.getLocation() + "\r\n";
            info += "Reason: " + pkcs7.getReason() + "\r\n";

            SimpleDateFormat date_format = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss.SS");
            info += "Signed on: " + date_format.format(pkcs7.getSignDate().getTime()) + "\r\n";
            TimeStampToken ts = pkcs7.getTimeStampToken();
            if (ts != null)
                info += "TimeStamp service: " + ts.getTimeStampInfo().getTsa() + "\r\n";
            try {
                info += "Timestamp verified? " + pkcs7.verifyTimestampImprint();
            } catch (GeneralSecurityException e) {
                info += "";
            }
            myPairKey.setInfo(info);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/all-bill");
    }
}
