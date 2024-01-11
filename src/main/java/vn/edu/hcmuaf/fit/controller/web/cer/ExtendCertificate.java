package vn.edu.hcmuaf.fit.controller.web.cer;

import org.bouncycastle.jce.provider.BouncyCastleProvider;
import vn.edu.hcmuaf.fit.api.cer.CerDAO;
import vn.edu.hcmuaf.fit.api.cer.Certificate;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.helper.cer.Cer;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.security.Security;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

@WebServlet(value = {"/extend-cer"})
public class ExtendCertificate extends HttpServlet {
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
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            String cerId = req.getParameter("cerId");
            String passwordCerOld = req.getParameter("password_cer_old_2");
            System.out.println(passwordCerOld);
            String passwordCerNew = req.getParameter("password_cer_new_2");
            System.out.println(passwordCerNew);
            User user = (User) SessionUntil.get(req, "USER");
            Certificate certificate = CerDAO.getInstance().getCer(" and userId = " + user.getId() + " and status='EXPIRED' and id = " + cerId).get();
            InputStream cer = certificate.getData();
            InputStream inputStream = Cer.changePasswordKeyStore(cer, passwordCerOld, passwordCerNew);
            if (inputStream == null) {
                List<String> err = new ArrayList<>();
                err.add("mật khẩu cũ không đúng");
                SessionUntil.set(req, "errors8", err);
                SessionUntil.set(req, "type", "error");
                SessionUntil.set(req, "message", "mật khẩu cũ không đúng");
                resp.sendRedirect("/user-profile#panel25#show8");
            } else {
                Certificate certificate1 = new Certificate();
                certificate1.setData(inputStream);
                certificate1.setId(certificate.getId());
                certificate1.setUpdated_at(new java.sql.Timestamp(System.currentTimeMillis()));
                certificate1.setEndDate(new Timestamp(System.currentTimeMillis() + 365 * 24 * 60 * 60 * 1000L));
                CerDAO.getInstance().update(" update certificates set status = 'EXPIRED' where userId = " + user.getId(), null);
                CerDAO.getInstance().update(" update certificates set data = :t.data , status='SELECTED' , updated_at = :t.updated_at , endDate = :t.endDate where id= :t.id", certificate1);
                SessionUntil.set(req, "type", "success");
                SessionUntil.set(req, "message", "gia hạn thành công");
                resp.sendRedirect("/user-profile#panel25");
            }

        } catch (Exception e) {
            SessionUntil.set(req, "type", "error");
            SessionUntil.set(req, "message", "Something's went wrong!");
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Internal Server Error");
        }
    }

    @Override
    public void init() throws ServletException {
        Security.addProvider(new BouncyCastleProvider());
        super.init();
    }
}
