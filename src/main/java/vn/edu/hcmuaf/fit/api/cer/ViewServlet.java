package vn.edu.hcmuaf.fit.api.cer;

import com.google.gson.Gson;
import org.bouncycastle.asn1.ASN1ObjectIdentifier;
import org.bouncycastle.asn1.x500.RDN;
import org.bouncycastle.asn1.x500.X500Name;
import org.bouncycastle.asn1.x500.style.BCStyle;
import org.bouncycastle.asn1.x500.style.IETFUtils;
import org.bouncycastle.asn1.x509.SubjectPublicKeyInfo;
import org.bouncycastle.openssl.PEMException;
import org.bouncycastle.openssl.PEMParser;
import org.bouncycastle.openssl.jcajce.JcaPEMKeyConverter;
import org.bouncycastle.pkcs.PKCS10CertificationRequest;
import vn.edu.hcmuaf.fit.helper.cer.MyPairKey;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.*;
import java.security.PublicKey;
import java.util.Base64;

@WebServlet(name = "ViewCertificate_Servlet", value = "/viewCertificate")
public class ViewServlet extends HttpServlet {

    //    @Override
//    protected void doGet(HttpServletRequest request, HttpServletResponse response)
//            throws ServletException, IOException {
//        String id = request.getParameter("id");
//        Certificate myCertificate = CerDAO.getInstance().get(" and id=" + id, Certificate.class).orElse(null);
//
//        if (myCertificate != null) {
//            try (InputStream inputStream = myCertificate.getData();
//                 BufferedReader pemReader = new BufferedReader(new InputStreamReader(inputStream))) {
//
//                MyPairKey myPairKey = extractPublicKeyAndInfo(inputStream);
//
//                if (myPairKey != null) {
//                    sendJsonResponse(response, myPairKey);
//                } else {
//                    System.err.println("ERROR!");
//                }
//            } catch (IOException ex) {
//                ex.printStackTrace();
//            }
//        } else {
//            System.err.println("Certificate not found!");
//        }
//    }
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String id = request.getParameter("id");
        Certificate myCertificate = CerDAO.getInstance().get(" and id=" + id, Certificate.class).orElse(null);

        if (myCertificate != null) {
            byte[] data = myCertificate.getData();

            // Giả sử extractPublicKeyAndInfo cần InputStream, bạn có thể tạo một từ byte[]
            try (InputStream inputStream = new ByteArrayInputStream(data)) {
                MyPairKey myPairKey = extractPublicKeyAndInfo(inputStream);

                if (myPairKey != null) {
                    sendJsonResponse(response, myPairKey);
                } else {
                    System.err.println("ERROR!");
                }
            } catch (IOException ex) {
                ex.printStackTrace();
            }
        } else {
            System.err.println("Certificate not found!");
        }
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

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/all-certificate");

    }
}
