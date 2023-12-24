package vn.edu.hcmuaf.fit.controller.web.cer;

import vn.edu.hcmuaf.fit.api.cer.CerDAO;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.helper.cer.Cer;
import vn.edu.hcmuaf.fit.helper.cer.PDFDigitalSigning;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;

@WebServlet(value = {"/change-pass-cer"})
public class ChangePassCertificate extends HttpServlet {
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
            String passwordCerOld = req.getParameter("password_cer_old");
            String passwordCerNew = req.getParameter("password_cer_new");
            User user = (User) SessionUntil.get(req, "USER");
            InputStream cer = CerDAO.getInstance().getCer(" and userId = " + user.getId() + " and status='SELECTED'").get().getData();
            cer = get(cer);
            System.out.println(cer);
            System.out.println(passwordCerOld);
            System.out.println(passwordCerNew);
            InputStream inputStream = PDFDigitalSigning.changePasswordKeyStore(cer, passwordCerOld, passwordCerNew);
            if (inputStream == null) {
                List<String> err = new ArrayList<>();
                err.add("mật khẩu cũ không đúng");
                SessionUntil.set(req, "errors5", err);
                resp.sendRedirect("/user-profile#panel25#show7");
            } else {
                SessionUntil.set(req, "type", "success");
                SessionUntil.set(req, "message", "thay đổi thành công");
                resp.sendRedirect("/user-profile#panel25");
            }

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Internal Server Error");
        }
    }


}
