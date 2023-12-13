package vn.edu.hcmuaf.fit.api.cer;

import com.google.gson.Gson;
import org.bouncycastle.jce.provider.BouncyCastleProvider;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.helper.cer.MyPairKey;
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
import java.security.Security;
import java.sql.Timestamp;

@WebServlet(name = "SaveCertificateFileAPI", urlPatterns = {"/save-certificate"})
@MultipartConfig(maxFileSize = 16177215)
public class SaveCertificateFileAPI extends HttpServlet {

//    @Override
//    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
//        BouncyCastleProvider provider = new BouncyCastleProvider();
//        Security.addProvider(provider);
//        User acc = (User) SessionUntil.get(req, "USER");
//
//        if (acc != null) {
//            try {
//                try (InputStream inputStream = getCertificateInputStream(req)) {
//                    saveCertificateToDatabase(acc, inputStream);
//                    Gson gson = new Gson();
//                    resp.setContentType("application/json");
//                    resp.setCharacterEncoding("UTF-8");
//                }
//            } catch (IOException | ServletException e) {
//                e.printStackTrace(); // Handle or log the exception appropriately
//                resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Internal Server Error");
//            }
//        }
//    }
//
//
//    private InputStream getCertificateInputStream(HttpServletRequest req) throws IOException, ServletException {
//        Part filePart = req.getPart("data-certificate");
//        if (filePart == null) {
//            throw new ServletException("Certificate file not provided");
//        }
//
//        InputStream inputStream = filePart.getInputStream();
//        ByteArrayOutputStream resultOutputStream = new ByteArrayOutputStream();
//        byte[] buffer = new byte[1024];
//        int bytesRead;
//
//        while ((bytesRead = inputStream.read(buffer)) != -1) {
//            resultOutputStream.write(buffer, 0, bytesRead);
//        }
//
//        byte[] resultBuff = resultOutputStream.toByteArray();
//        return new ByteArrayInputStream(resultBuff);
//    }
//
//
//    private void saveCertificateToDatabase(User acc, InputStream inputStream) {
//
//        Certificate myCertificate = new Certificate();
//        myCertificate.setUserId(acc.getId());
//        Timestamp timestamp = new Timestamp(System.currentTimeMillis());
//        myCertificate.setStartDate(timestamp);
//        myCertificate.setData(inputStream);
//
//        if (CerDAO.getInstance().getCertificateByStatus(acc.getId(),
//                vn.edu.hcmuaf.fit.constant.Certificate.SELECTED.getQuery()).isEmpty()) {
//            myCertificate.setStatus(vn.edu.hcmuaf.fit.constant.Certificate.SELECTED.getQuery());
//        } else {
//            myCertificate.setStatus(vn.edu.hcmuaf.fit.constant.Certificate.AVAILABLE.getQuery());
//        }
//
//        CerDAO.getInstance().create(myCertificate);
//
//    }

}
