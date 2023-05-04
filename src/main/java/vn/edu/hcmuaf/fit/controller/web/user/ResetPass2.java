package vn.edu.hcmuaf.fit.controller.web.user;

import vn.edu.hcmuaf.fit.controller.api.confirmationtoken.ConfirmationTokenDAO;
import vn.edu.hcmuaf.fit.controller.api.confirmationtoken.ConfirmationToken;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Timestamp;

@WebServlet(name = "ResetPass2", value = "/reset-pass2")
public class ResetPass2 extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String email = request.getParameter("email");
        String key = request.getParameter("key");

        String page = "/home";
        ConfirmationToken confirmationToken = new ConfirmationTokenDAO().get(" and token='" + key + "'", ConfirmationToken.class, null).orElse(null);
        if (confirmationToken != null) {
            if (confirmationToken._user().getEmail().equals(email)) {
                if (confirmationToken.getExpired_at().before(new Timestamp(System.currentTimeMillis()))) {
                    SessionUntil.set(request, "PASS", email);
                    new ConfirmationTokenDAO().active(key);
                    page = "/pass";
                } else {
                    SessionUntil.set(request, "type", "error");
                    SessionUntil.set(request, "message", "token da het han vui long ban dang nhap lai");
                }
            } else {
                SessionUntil.set(request, "type", "error");
                SessionUntil.set(request, "message", "lỗi email");
            }
        } else {
            SessionUntil.set(request, "type", "error");
            SessionUntil.set(request, "message", "token không tồn tại");
        }
        response.sendRedirect(page);


    }
}
