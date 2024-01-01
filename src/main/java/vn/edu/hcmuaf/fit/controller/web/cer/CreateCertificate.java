package vn.edu.hcmuaf.fit.controller.web.cer;

import com.google.gson.Gson;
import org.bouncycastle.jce.provider.BouncyCastleProvider;
import vn.edu.hcmuaf.fit.api.cer.CerDAO;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.helper.cer.Cer;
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
import java.util.Arrays;
import java.util.Base64;
import java.util.Calendar;

@WebServlet(value = {"/create-cer"})
public class CreateCertificate extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            String cn = req.getParameter("CN");
            String ou = req.getParameter("OU");
            String o = req.getParameter("O");
            String l = req.getParameter("L");
            String s = req.getParameter("S");
            String c = req.getParameter("C");
            String passKeyStore = req.getParameter("passKeyStore");
            User acc = (User) SessionUntil.get(req, "USER");
            Cer.generateAndLoadKeyStore2(acc, passKeyStore, cn, ou, o, s, l, c);
            SessionUntil.set(req, "type", "success");
            SessionUntil.set(req, "message", "tạo cer thành công");
            resp.sendRedirect("/user-profile#panel25");
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Internal Server Error");
        }
    }


}
