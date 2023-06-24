package vn.edu.hcmuaf.fit.controller.admin.user;

import org.mindrot.jbcrypt.BCrypt;
import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.controller.api.confirmationtoken.ConfirmationToken;
import vn.edu.hcmuaf.fit.controller.api.confirmationtoken.ConfirmationTokenDAO;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;
import vn.edu.hcmuaf.fit.helper.MailVerify;
import vn.edu.hcmuaf.fit.until.CookieUntil;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

@WebServlet(urlPatterns = {"/login/admin"})
public class AdminController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        User user = (User) SessionUntil.get(request, "ADMIN");
        if (user != null)
            response.sendRedirect("/admin/home");
        else
            request.getRequestDispatcher("/views/admin/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws
            ServletException, IOException {
        String userName = request.getParameter("email");
        String userPass = request.getParameter("pass");
        String remember = request.getParameter("remem");
        List<String> errors = new ArrayList<>();
        User user = new UserDAO().get(" and email='" + userName + "' and permission ='ADMIN'", User.class, null, null).orElse(null);
        if (user != null) {
            if (user.getMethod_pass()) {
                // check pass
                if (BCrypt.checkpw(userPass, user.getPassword())) {
                    // check active
                    if (!user.isActive()) {
                        String code = UUID.randomUUID().toString();
                        errors.add("Vui lòng kiểm tra và xác thực tài khoản trong email của bạn");
                        ConfirmationToken code1 = new ConfirmationToken();
                        code1.setToken(code);
                        code1.setUserId(user.getId());
                        code1.setMethod("register");
                        new ConfirmationTokenDAO().save(code1);
                        MailVerify.send(userName, user.getName(), code);
                    } else {
                        if (remember != null) {
                            CookieUntil.add("username2", userName, 3, response);
                            CookieUntil.add("password2", userPass, 3, response);
                        }
                        if (remember == null) {
                            CookieUntil.add("username2", userName, 0, response);
                            CookieUntil.add("password2", userPass, 0, response);
                        }

                    }

                } else {
                    String failedAttempts = CookieUntil.get("failedAttempts2", request);
                    if (failedAttempts != null) {
                        int n = Integer.parseInt(failedAttempts);
                        n++;
                        CookieUntil.addM("failedAttempts2", n + "", 15, response);
                        LogDAO l = new LogDAO();
                        l.saveLogALERTAdmin(request, "Sai mật khẩu, lần thử lại thứ " + n, AdminController.class);
                    } else {

                        CookieUntil.addM("failedAttempts2", "1", 15, response);
                        new LogDAO().saveLogInfoAdmin(request, "Sai mật khẩu, lần thử lại thứ 1", AdminController.class);
                    }
                    errors.add("Sai mật khẩu vui lòng đăng nhập lại");
                    request.setAttribute("username", userName);
                    if (remember != null) request.setAttribute("remem", "checked");

                }

            } else {
                errors.add("Email này chưa được đăng ký mật khẩu");
                new LogDAO().saveLogInfoAdmin(request, "Email này chưa được đăng ký mật khẩu", AdminController.class);
            }
        } else {
            errors.add("Email này không tồn tại");
            new LogDAO().saveLogInfoAdmin(request, "Email này không tồn tại", AdminController.class);
        }
        if (!errors.isEmpty()) {

            request.setAttribute("errors", errors);

            request.getRequestDispatcher("/views/admin/login.jsp").forward(request, response);
        } else {
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "Đăng nhập thành công");
            new LogDAO().saveLogInfoAdmin(request, "Đăng nhập thành công", AdminController.class);
            SessionUntil.set(request, Variable.Global.ADMIN.toString(), user);
            CookieUntil.addM("failedAttempts2", "0", 0, response);
            response.sendRedirect("/admin/home");
        }

    }
}
