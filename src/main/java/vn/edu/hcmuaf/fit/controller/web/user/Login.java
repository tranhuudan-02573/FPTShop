package vn.edu.hcmuaf.fit.controller.web.user;

import org.mindrot.jbcrypt.BCrypt;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.controller.api.confirmationtoken.ConfirmationToken;
import vn.edu.hcmuaf.fit.controller.api.confirmationtoken.ConfirmationTokenDAO;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;
<<<<<<< Updated upstream
import vn.edu.hcmuaf.fit.helper.MailVerify;
=======
>>>>>>> Stashed changes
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

@WebServlet(name = "login", value = "/login")
public class Login extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String path = request.getParameter("path");
        String userName = request.getParameter("fEmail");
        String userPass = request.getParameter("fPass");
        String remember = request.getParameter("remember");
        List<String> errors = new ArrayList<>();
<<<<<<< Updated upstream
        User user = new UserDAO().get(" and email='" + userName + "' and permission ='USER' ", User.class, null, null).orElse(null);
=======

        User user = new UserDAO().get(" and email='" + userName + "'", User.class, null, null).orElse(null);
>>>>>>> Stashed changes
        if (user != null) {
            if (user.getMethod_pass()) {
                // check pass
                if (BCrypt.checkpw(userPass, user.getPassword())) {
                    // check active
                    if (!user.isActive()) {
                        String code = UUID.randomUUID().toString();
                        SessionUntil.set(request, "type", "success");
<<<<<<< Updated upstream
                        SessionUntil.set(request, "message", "Vui lòng kiểm tra và xác thực tài khoản trong email của bạn");
//                        if (!new ConfirmationTokenDAO().get(" and userId=" + user.getId() + " and method='REGISTER' and expired_at > NOW() and confirmed_at is null", ConfirmationToken.class, null).isPresent())
//                            response.sendRedirect("/active?email=" + userName + "&key=" + code + "&name=" + user.getName());
                        ConfirmationToken code1 = new ConfirmationToken();
                        code1.setToken(code);
                        code1.setUserId(user.getId());
                        code1.setMethod("register");
                        new ConfirmationTokenDAO().save(code1);
                        MailVerify.send(userName, user.getName(), code);
=======
                        SessionUntil.set(request, "message", "Vui lòng xác thực tài khoản trong email của bạn trong thoi gian 10p");
                        if (!new ConfirmationTokenDAO().get(" and userId=" + user.getId() + " and method='REGISTER' and expired_at > NOW() and confirmed_at is null", ConfirmationToken.class, null).isPresent())
                            response.sendRedirect("/active?email=" + userName + "&key=" + code + "&name=" + user.getName());
>>>>>>> Stashed changes
                    } else {
                        if (remember != null) {
                            CookieUntil.add("username", userName, 3, response);
                            CookieUntil.add("password", userPass, 3, response);
                        }
                        if (remember == null) {
                            CookieUntil.add("username", userName, 0, response);
                            CookieUntil.add("password", userPass, 0, response);
                        }

                    }

                } else {
                    String failedAttempts = CookieUntil.get("failedAttempts", request);
                    if (failedAttempts != null) {
                        int n = Integer.parseInt(failedAttempts);
                        n++;
                        CookieUntil.addM("failedAttempts", n + "", 15, response);
                    } else {

                        CookieUntil.addM("failedAttempts", "1", 15, response);

                    }
                    errors.add("Sai mật khẩu vui lòng đăng nhập lại");
                }

            } else {
                errors.add("Email này chưa được đăng ký mật khẩu");
            }
        } else {
            errors.add("Email này không tồn tại");
        }
        if (!errors.isEmpty()) {
            SessionUntil.set(request, "errors", errors);
            SessionUntil.set(request, "username", userName);
        } else {
            SessionUntil.set(request, "type", "success");
<<<<<<< Updated upstream
            SessionUntil.set(request, "message", "Đăng nhập thành công");
            SessionUntil.set(request, Variable.Global.USER.toString(), user);
            CookieUntil.add("tinh", user.getProvinceID() + "", 3, response);
            CookieUntil.add("huyen", user.getDistrictID() + "", 3, response);
            CookieUntil.add("xa", user.getWardCode(), 3, response);
            CookieUntil.addM("failedAttempts", "0", 0, response);
            path = "/user-profile#panel21";
=======
            SessionUntil.set(request, "massage", "Đăng nhập thành công");
            SessionUntil.set(request, Variable.Global.USER.toString(), user);
            CookieUntil.addM("failedAttempts", "0", 0, response);
            if (user.getPermission().equals(Variable.Global.ADMIN.toString()))
                path = "/admin/home";
            if (user.getPermission().equals(Variable.Global.USER.toString()))
                path = "/user-profile";
>>>>>>> Stashed changes
        }
        response.sendRedirect(path);


    }


}