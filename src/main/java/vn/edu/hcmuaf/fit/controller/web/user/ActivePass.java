package vn.edu.hcmuaf.fit.controller.web.user;

import vn.edu.hcmuaf.fit.api.confirmationtoken.ConfirmationToken;
import vn.edu.hcmuaf.fit.api.confirmationtoken.ConfirmationTokenDAO;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.api.users.UserDAO;
import vn.edu.hcmuaf.fit.config.logs.LogDAO;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Timestamp;

@WebServlet(urlPatterns = {"/activepass"})
public class ActivePass extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String token = request.getParameter("token");
        String pass = request.getParameter("pass");
        String page = "/home";
        ConfirmationToken confirmationToken = ConfirmationTokenDAO.getInstance()
                .get(" and token = '" + token + "' and method='reset-pass'", ConfirmationToken.class, null).orElse(null);

        if (confirmationToken != null) {
            if (confirmationToken.getExpired_at().before(new Timestamp(System.currentTimeMillis()))) {
                SessionUntil.set(request, "type", "error");

                LogDAO.getInstance()
                        .saveLogInfo(request, "token đã hết hạn vui lòng đăng nhập lại", ActiveEmail.class);

                SessionUntil.set(request, "message", "token đã hết hạn vui lòng đăng nhập lại");
            } else if (confirmationToken.getConfirmed_at() != null) {

                LogDAO.getInstance()
                        .saveLogInfo(request, "token đã được sử dụng vui lòng đăng nhập lại", ActiveEmail.class);

                SessionUntil.set(request, "type", "error");
                SessionUntil.set(request, "message", "token đã được sử dụng vui lòng đăng nhập lại");
            } else {
                User user = confirmationToken._user();
                ConfirmationTokenDAO.getInstance()
                        .active(token);
                UserDAO.getInstance()
                        .updatePass(user, pass);
                SessionUntil.set(request, "type", "success");


                LogDAO.getInstance()
                        .saveLogInfo(request, "chúc mừng bạn đã reset mật khẩu thành công", ActiveEmail.class);

                SessionUntil.set(request, "message", "chúc mừng bạn đã reset mật khẩu thành công");
                page = "/home#show";
            }
        }
        response.sendRedirect(page);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String key = request.getParameter("key");
        String pass = request.getParameter("pass");
        String page = "";
        ConfirmationToken confirmationToken = ConfirmationTokenDAO.getInstance()
                .get(" and token='" + key + "'", ConfirmationToken.class, null).orElse(null);
        if (confirmationToken != null && confirmationToken.getExpired_at().before(new Timestamp(System.currentTimeMillis()))) {
            SessionUntil.set(request, "type", "error");
            SessionUntil.set(request, "message", "token da het han vui long ban dang nhap lai");
            page = "/user-profile";

        } else if (confirmationToken != null && confirmationToken.getConfirmed_at() != null) {
            SessionUntil.set(request, "type", "error");
            SessionUntil.set(request, "message", "token da sd vui long ban dang nhap lai");
            page = "/user-profile";

        } else {
            ConfirmationTokenDAO.getInstance()
                    .active(key);
            User user = UserDAO.getInstance().get(" and email='" + email + "'", User.class, null).get();
            UserDAO.getInstance()
                    .updatePass(user, pass);
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "da cap nhat thanh cong");
            SessionUntil.delItem(request, Variable.Global.USER.toString());
            SessionUntil.set(request, Variable.Global.USER.toString(), user);

        }
        response.sendRedirect("/user-profile");
    }

}