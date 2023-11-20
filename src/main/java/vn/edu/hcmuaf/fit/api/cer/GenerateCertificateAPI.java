package vn.edu.hcmuaf.fit.api.cer;

import com.google.gson.Gson;
import vn.edu.hcmuaf.fit.helper.cer.GenderKeyStore;
import vn.edu.hcmuaf.fit.helper.cer.MyPairKey;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.security.KeyStore;
import java.security.PrivateKey;
import java.security.cert.Certificate;
import java.util.Base64;

@WebServlet(name = "GenerateCertificateAPI", urlPatterns = {"/generate-cer"})
public class GenerateCertificateAPI extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            handleCertificateGeneration(req, resp);
        } catch (Exception e) {
            e.printStackTrace(); // Handle or log the exception appropriately
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Internal Server Error");
        }
    }

    private void handleCertificateGeneration(HttpServletRequest req, HttpServletResponse resp)
            throws Exception {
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

        File file = getResourceFile(req);
        myKeyStore.createKeyStoreFile(file.getAbsolutePath(), passKeyStore);
        myKeyStore.loadEntriesToKeyStoreFile(file.getAbsolutePath(), passKeyStore, passKeyStore, algorithmGenKey, algorithmSig, keySize, cn, ou, o, s, l, c);

        MyPairKey myPairKey = extractKeysFromKeyStore(myKeyStore, file.getAbsolutePath(), passKeyStore);

        sendJsonResponse(resp, myPairKey);
    }

    private String getSignatureAlgorithm(String algorithmGenKey, String algorithmHash) {
        return algorithmGenKey.equals("EC") ? algorithmHash + "withECDSA" : algorithmHash + "with" + algorithmGenKey;
    }

    private File getResourceFile(HttpServletRequest request) {
        ServletContext context = request.getServletContext();
        String fullPath = context.getRealPath("/template/keystore.jks");
        System.out.println(fullPath);
        return new File(fullPath);
    }

    private MyPairKey extractKeysFromKeyStore(GenderKeyStore myKeyStore, String keyStorePath, String passKeyStore)
            throws Exception {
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

    private void sendJsonResponse(HttpServletResponse response, MyPairKey myPairKey) throws IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("utf-8");
        String json = new Gson().toJson(myPairKey);

        try (PrintWriter out = response.getWriter()) {
            out.println(json);
        }
    }
}
