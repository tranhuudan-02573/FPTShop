package vn.edu.hcmuaf.fit.controller.web.user;

import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.controller.api.confirmationtoken.ConfirmationToken;
import vn.edu.hcmuaf.fit.controller.api.confirmationtoken.ConfirmationTokenDAO;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Timestamp;

@WebServlet(urlPatterns = {"/active"}, name = "active")
public class ActiveEmail extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//        String email = request.getParameter("email");
//        String key = request.getParameter("key");
//        String userName = request.getParameter("name");
//        MailVerify.send(email, userName, key);
//        new ConfirmationTokenDAO().save(key);
//        SessionUntil.set(request, "type", "success");
//        SessionUntil.set(request, "message", "kiem tra mail cua ban");
//        request.getRequestDispatcher("/home?page=1&different=moi").forward(request, response);

        String key = request.getParameter("token");
<<<<<<< Updated upstream
        String page = "/home";
        ConfirmationToken confirmationToken = new AbstractDAO<ConfirmationToken>("confirmationtoken").get(" and token='" + key + "' and method = 'register'", ConfirmationToken.class, null).orElse(null);
=======
        String page = "/home?page=1&different=moi";
        ConfirmationToken confirmationToken = new AbstractDAO<ConfirmationToken>("confirmationtoken").get(" and token='" + key + "'", ConfirmationToken.class, null).orElse(null);
>>>>>>> Stashed changes
        if (confirmationToken != null) {
            if (confirmationToken.getExpired_at().before(new Timestamp(System.currentTimeMillis()))) {
                SessionUntil.set(request, "type", "error");
                SessionUntil.set(request, "message", "token đã hết hạn vui lòng đăng nhập lại");
            } else if (confirmationToken.getConfirmed_at() != null) {
                SessionUntil.set(request, "type", "error");
                SessionUntil.set(request, "message", "token đã được sử dụng vui lòng đăng nhập lại");
            } else {
                Integer userId = confirmationToken.getUserId();
                new ConfirmationTokenDAO().active(key);
                new UserDAO().active(userId);

                SessionUntil.delItem(request, Variable.Global.USER.toString());

                SessionUntil.set(request, Variable.Global.USER.toString(), new UserDAO().get("and id = " + userId, User.class, null, null).get());
                SessionUntil.set(request, "type", "success");
                SessionUntil.set(request, "message", "chúc mừng bạn đã kích hoạt tài khoản thành công");
                page = "/user-profile";
            }
        }
        response.sendRedirect(page);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String key = request.getParameter("token");
        String page = "/home?page=1&different=moi";
        ConfirmationToken confirmationToken = new AbstractDAO<ConfirmationToken>("confirmationtoken").get(" and token='" + key + "'", ConfirmationToken.class, null).orElse(null);
        if (confirmationToken != null) {
            if (confirmationToken.getExpired_at().before(new Timestamp(System.currentTimeMillis()))) {
                SessionUntil.set(request, "type", "error");
                SessionUntil.set(request, "message", "token đã hết hạn vui lòng đăng nhập lại");
            } else if (confirmationToken.getConfirmed_at() != null) {
                SessionUntil.set(request, "type", "error");
                SessionUntil.set(request, "message", "token đã được sử dụng vui lòng đăng nhập lại");
            } else {
                Integer userId = confirmationToken.getUserId();
                new ConfirmationTokenDAO().active(key);
                new UserDAO().active(userId);

                SessionUntil.delItem(request, Variable.Global.USER.toString());

                SessionUntil.set(request, Variable.Global.USER.toString(), new UserDAO().get("and id = " + userId, User.class, null, null).get());
                SessionUntil.set(request, "type", "success");
                SessionUntil.set(request, "message", "chúc mừng bạn đã kích hoạt tài khoản thành công");
                page = "/user-profile";
            }
        }
        response.sendRedirect(page);
    }

}
