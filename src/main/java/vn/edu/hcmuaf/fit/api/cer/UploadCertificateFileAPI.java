package vn.edu.hcmuaf.fit.api.cer;

import com.google.gson.Gson;
import org.bouncycastle.asn1.ASN1ObjectIdentifier;
import org.bouncycastle.asn1.x500.RDN;
import org.bouncycastle.asn1.x500.X500Name;
import org.bouncycastle.asn1.x500.style.BCStyle;
import org.bouncycastle.asn1.x500.style.IETFUtils;
import org.bouncycastle.asn1.x509.SubjectPublicKeyInfo;
import org.bouncycastle.jce.provider.BouncyCastleProvider;
import org.bouncycastle.openssl.PEMException;
import org.bouncycastle.openssl.PEMParser;
import org.bouncycastle.openssl.jcajce.JcaPEMKeyConverter;
import org.bouncycastle.pkcs.PKCS10CertificationRequest;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.helper.cer.MyPairKey;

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
import java.util.Base64;

@WebServlet(name = "UploadCertificateFileAPI", urlPatterns = {"/upload-certificate"})
@MultipartConfig(maxFileSize = 16177215)
public class UploadCertificateFileAPI extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        BouncyCastleProvider provider = new BouncyCastleProvider();
        Security.addProvider(provider);
        User acc = (User) req.getSession().getAttribute("USER");

        if (acc != null) {
            try {
                handleCertificateUpload(req, resp, acc);
            } catch (IOException | ServletException e) {
                e.printStackTrace(); // Handle or log the exception appropriately
                resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Internal Server Error");
            }
        }
    }

    private void handleCertificateUpload(HttpServletRequest req, HttpServletResponse resp, User acc)
            throws IOException, ServletException {
        try (InputStream inputStream = getCertificateInputStream(req)) {
            MyPairKey myPairKey = extractPublicKeyAndInfo(inputStream);

            if (myPairKey != null) {
                sendJsonResponse(resp, myPairKey);
            } else {
                System.err.println("ERROR!");
            }
        }
    }

    private InputStream getCertificateInputStream(HttpServletRequest req) throws IOException, ServletException {
        Part filePart = req.getPart("data-certificate");
        if (filePart == null) {
            throw new ServletException("Certificate file not provided");
        }

        InputStream imageStream = filePart.getInputStream();
        byte[] resultBuff = readInputStream(imageStream);

        return new ByteArrayInputStream(resultBuff);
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

    private MyPairKey extractPublicKeyAndInfo(InputStream inputStream) throws IOException {
        MyPairKey myPairKey = new MyPairKey();
        PublicKey pubKey = null;
        X500Name x500Name = null;

        try (PEMParser pemParser = new PEMParser(new BufferedReader(new InputStreamReader(inputStream)))) {
            PKCS10CertificationRequest csr = (PKCS10CertificationRequest) pemParser.readObject();
            SubjectPublicKeyInfo pkInfo = csr.getSubjectPublicKeyInfo();
            JcaPEMKeyConverter converter = new JcaPEMKeyConverter();
            x500Name = csr.getSubject();

            try {
                pubKey = converter.getPublicKey(pkInfo);
            } catch (PEMException e) {
                e.printStackTrace();
            }
        }

        if (pubKey != null) {
            myPairKey.setPublicKey(new String(Base64.getEncoder().encode(pubKey.getEncoded())));
            String info = "";
            info += getText("Common Name", BCStyle.CN, x500Name) + "\r\n";
            info += getText("Organization Unit", BCStyle.OU, x500Name) + "\r\n";
            info += getText("Organization Name", BCStyle.O, x500Name) + "\r\n";
            info += getText("Locality Name", BCStyle.L, x500Name) + "\r\n";
            info += getText("State Name", BCStyle.ST, x500Name) + "\r\n";
            info += getText("Country", BCStyle.C, x500Name);
            myPairKey.setInfo(info);
        }

        return myPairKey;
    }

    private String getText(String title, ASN1ObjectIdentifier spec, X500Name x500Name) {
        RDN cn = x500Name.getRDNs(spec)[0];
        return title + ": " + IETFUtils.valueToString(cn.getFirst().getValue());
    }

    private void sendJsonResponse(HttpServletResponse response, MyPairKey myPairKey) throws IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("utf-8");
        String json = new Gson().toJson(myPairKey);

        try (PrintWriter out = response.getWriter()) {
            out.println(json);
        }
    }
}
