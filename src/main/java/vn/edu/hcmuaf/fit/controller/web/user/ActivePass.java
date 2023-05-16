package vn.edu.hcmuaf.fit.controller.web.user;

import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.controller.api.confirmationtoken.ConfirmationToken;
import vn.edu.hcmuaf.fit.controller.api.confirmationtoken.ConfirmationTokenDAO;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
<<<<<<< Updated upstream
=======
import vn.edu.hcmuaf.fit.helper.MailVerify;
>>>>>>> Stashed changes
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
<<<<<<< Updated upstream
        String page = "/home";
        ConfirmationToken confirmationToken = new ConfirmationTokenDAO().get(" and token = '" + token + "' and method='reset-pass'", ConfirmationToken.class, null).orElse(null);

        if (confirmationToken != null) {
            if (confirmationToken.getExpired_at().before(new Timestamp(System.currentTimeMillis()))) {
                SessionUntil.set(request, "type", "error");
                SessionUntil.set(request, "message", "token đã hết hạn vui lòng đăng nhập lại");
            } else if (confirmationToken.getConfirmed_at() != null) {
                SessionUntil.set(request, "type", "error");
                SessionUntil.set(request, "message", "token đã được sử dụng vui lòng đăng nhập lại");
            } else {
                User user = confirmationToken._user();
                new ConfirmationTokenDAO().active(token);
                new UserDAO().updatePass(user, pass);
                SessionUntil.set(request, "type", "success");
                SessionUntil.set(request, "message", "chúc mừng bạn đã reset mật khẩu thành công");
                page = "/home#show";
            }
        }
        response.sendRedirect(page);

        //        String email = request.getParameter("email");
//        String key = request.getParameter("token");
//        String pass = request.getParameter("pass");
//        String userName = request.getParameter("name");
//        MailVerify.send(email, userName, key);
//        ConfirmationToken confirmationToken = new ConfirmationToken();
//        confirmationToken.setToken(key);
//        confirmationToken.setMethod("active-pass");
//        confirmationToken.setUserId(new UserDAO().get(" and email='" + email + "'", User.class, null).get().getId());
//
//        new ConfirmationTokenDAO().save(confirmationToken);
//        SessionUntil.set(request, "type", "success");
//        SessionUntil.set(request, "message", "kiem tra mail cua ban");
//        response.sendRedirect("/home?page=1&different=moi");
=======
        String userName = request.getParameter("name");
        MailVerify.send(email, userName, key);
        ConfirmationToken confirmationToken = new ConfirmationToken();
        confirmationToken.setToken(key);
        confirmationToken.setMethod("active-pass");
        confirmationToken.setUserId(new UserDAO().get(" and email='" + email + "'", User.class, null).get().getId());

        new ConfirmationTokenDAO().save(confirmationToken);
        SessionUntil.set(request, "type", "success");
        SessionUntil.set(request, "message", "kiem tra mail cua ban");
        response.sendRedirect("/home?page=1&different=moi");
>>>>>>> Stashed changes
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String key = request.getParameter("key");
        String pass = request.getParameter("pass");
        String page = "";
        ConfirmationToken confirmationToken = new AbstractDAO<ConfirmationToken>("confirmationtoken").get(" and token='" + key + "'", ConfirmationToken.class, null).orElse(null);
        if (confirmationToken != null && confirmationToken.getExpired_at().before(new Timestamp(System.currentTimeMillis()))) {
            SessionUntil.set(request, "type", "error");
            SessionUntil.set(request, "message", "token da het han vui long ban dang nhap lai");
            page = "/user-profile";

        } else if (confirmationToken != null && confirmationToken.getConfirmed_at() != null) {
            SessionUntil.set(request, "type", "error");
            SessionUntil.set(request, "message", "token da sd vui long ban dang nhap lai");
            page = "/user-profile";

        } else {
            new ConfirmationTokenDAO().active(key);
            User user = new UserDAO().get(" and email='" + email + "'", User.class, null).get();
            new UserDAO().updatePass(user, pass);
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "da cap nhat thanh cong");
            SessionUntil.delItem(request, Variable.Global.USER.toString());
            SessionUntil.set(request, Variable.Global.USER.toString(), user);

        }
        response.sendRedirect("/user-profile");
    }

}