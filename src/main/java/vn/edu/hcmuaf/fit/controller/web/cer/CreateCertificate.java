package vn.edu.hcmuaf.fit.controller.web.cer;

import com.google.gson.Gson;
import org.bouncycastle.jce.provider.BouncyCastleProvider;
import vn.edu.hcmuaf.fit.api.cer.CerDAO;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.helper.cer.GenderKeyStore;
import vn.edu.hcmuaf.fit.helper.cer.MyPairKey;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.*;
import java.net.URL;
import java.security.KeyStore;
import java.security.PrivateKey;
import java.security.Security;
import java.security.cert.Certificate;
import java.sql.Timestamp;
import java.util.Base64;
import java.util.Calendar;

@WebServlet(name = "GenerateCertificateAPI", urlPatterns = {"/create-cer"})
public class CreateCertificate extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            GenderKeyStore myKeyStore = GenderKeyStore.getInstance();
            String cn = req.getParameter("CN");
            String ou = req.getParameter("OU");
            String o = req.getParameter("O");
            String l = req.getParameter("L");
            String s = req.getParameter("S");
            String c = req.getParameter("C");
            String keySize = req.getParameter("keySize");
            String algorithmGenKey = req.getParameter("algorithmGenKey");
            String algorithmHash = req.getParameter("algorithmHashing");
            String passKeyStore = req.getParameter("passKeyStore");
            String algorithmSig = getSignatureAlgorithm(algorithmGenKey, algorithmHash);
            File file = new File("D:\\ATBMHTTT\\Web_ThayLong2\\src\\main\\webapp\\assets\\cer\\test.jks");
            myKeyStore.createKeyStoreFile(file.getAbsolutePath(), passKeyStore);
            myKeyStore.loadEntriesToKeyStoreFile(file.getAbsolutePath(), passKeyStore, passKeyStore, algorithmGenKey, algorithmSig, keySize, cn, ou, o, s, l, c);
//            MyPairKey myPairKey = extractKeysFromKeyStore(myKeyStore, file.getAbsolutePath(), passKeyStore);
            saveCer(req, resp, file);
            resp.sendRedirect("/user-profile#panel25");
        } catch (Exception e) {
            e.printStackTrace(); // Handle or log the exception appropriately
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Internal Server Error");
        }
    }


    private String getSignatureAlgorithm(String algorithmGenKey, String algorithmHash) {
        return algorithmGenKey.equals("EC") ? algorithmHash + "withECDSA" : algorithmHash + "with" + algorithmGenKey;
    }


    private MyPairKey extractKeysFromKeyStore(GenderKeyStore myKeyStore, String keyStorePath, String passKeyStore) throws Exception {
        MyPairKey myPairKey = new MyPairKey();

        // get KeyStore
        KeyStore ks = myKeyStore.getKeyStore(keyStorePath, passKeyStore);
        String alias = ks.aliases().nextElement();
        char[] pwdArray = passKeyStore.toCharArray();
        PrivateKey pk = (PrivateKey) ks.getKey(alias, pwdArray);
        Certificate[] chain = ks.getCertificateChain(alias);

        byte[] publicKeyBytes = Base64.getEncoder().encode(chain[0].getPublicKey().getEncoded());
        byte[] privateKeyBytes = Base64.getEncoder().encode(pk.getEncoded());

        myPairKey.setPrivateKey(new String(privateKeyBytes));
        myPairKey.setPublicKey(new String(publicKeyBytes));

        return myPairKey;
    }

    private byte[] getCertificateByteArray(File file) throws IOException {
        FileInputStream fileInputStream = new FileInputStream(file);
        ByteArrayOutputStream resultOutputStream = new ByteArrayOutputStream();
        byte[] buffer = new byte[1024];
        int bytesRead;

        while ((bytesRead = fileInputStream.read(buffer)) != -1) {
            resultOutputStream.write(buffer, 0, bytesRead);
        }

        fileInputStream.close(); // Đóng luồng đọc tệp

        return resultOutputStream.toByteArray();
    }


    private InputStream getCertificateInputStream(HttpServletRequest req) throws IOException, ServletException {
        Part filePart = req.getPart("data-certificate");
        if (filePart == null) {
            throw new ServletException("Certificate file not provided");
        }

        InputStream inputStream = filePart.getInputStream();
        ByteArrayOutputStream resultOutputStream = new ByteArrayOutputStream();
        byte[] buffer = new byte[1024];
        int bytesRead;

        while ((bytesRead = inputStream.read(buffer)) != -1) {
            resultOutputStream.write(buffer, 0, bytesRead);
        }

        byte[] resultBuff = resultOutputStream.toByteArray();
        return new ByteArrayInputStream(resultBuff);
    }

    private void saveCer(HttpServletRequest req, HttpServletResponse resp, File file) throws IOException {
        BouncyCastleProvider provider = new BouncyCastleProvider();
        Security.addProvider(provider);
        User acc = (User) SessionUntil.get(req, "USER");

        if (acc != null) {
            byte[] byteArr = getCertificateByteArray(file);
            saveCertificateToDatabase(acc, byteArr);
            Gson gson = new Gson();
            resp.setContentType("application/json");
            resp.setCharacterEncoding("UTF-8");
        }
    }

    private void saveCertificateToDatabase(User acc, byte[] byteArr) {
        vn.edu.hcmuaf.fit.api.cer.Certificate myCertificate = new vn.edu.hcmuaf.fit.api.cer.Certificate();
        myCertificate.setUserId(acc.getId());
        Timestamp timestamp = new Timestamp(System.currentTimeMillis());
        myCertificate.setStartDate(timestamp);
        myCertificate.setData(byteArr);
        myCertificate.setCreated_at(timestamp);
        myCertificate.setUpdated_at(timestamp);

        Calendar calendar = Calendar.getInstance();
        calendar.setTimeInMillis(timestamp.getTime());
        calendar.add(Calendar.DAY_OF_MONTH, 30);

        Timestamp endDate = new Timestamp(calendar.getTimeInMillis());
        myCertificate.setEndDate(endDate);
        if (!CerDAO.getInstance().getCertificateByStatus(acc.getId(),
                vn.edu.hcmuaf.fit.constant.Certificate.SELECTED.getQuery()).isEmpty()) {
            CerDAO.getInstance().updateCertificateStatus(acc.getId(), vn.edu.hcmuaf.fit.constant.Certificate.SELECTED.getQuery(), vn.edu.hcmuaf.fit.constant.Certificate.EXPIRED.getQuery());
        }
        myCertificate.setStatus(vn.edu.hcmuaf.fit.constant.Certificate.SELECTED.getQuery());

        CerDAO.getInstance().create(myCertificate);

    }
}
