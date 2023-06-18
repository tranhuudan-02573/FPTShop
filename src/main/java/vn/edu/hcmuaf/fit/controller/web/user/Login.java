package vn.edu.hcmuaf.fit.controller.web.user;

import org.mindrot.jbcrypt.BCrypt;
import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.controller.api.agency.Agency;
import vn.edu.hcmuaf.fit.controller.api.agency.AgencyDAO;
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
        User user = new UserDAO().get(" and email='" + userName + "'", User.class, null, null).orElse(null);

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
                    new LogDAO().saveLogALERT(request, "Đăng nhập thất bại "+ " --> " + userName, Login.class);

                    if (failedAttempts != null) {
                        int n = Integer.parseInt(failedAttempts);
                        n++;
                        CookieUntil.addM("failedAttempts", n + "", 15, response);
                        LogDAO l = new LogDAO();
                    } else {
                        CookieUntil.addM("failedAttempts", "1", 15, response);

                    }

                    errors.add("Sai mật khẩu vui lòng đăng nhập lại");
                }

            } else {

                errors.add("Email này chưa được đăng ký mật khẩu");
                new LogDAO().saveLogInfo(request, "Email này chưa được đăng ký mật khẩu", Login.class);
            }
        } else {
            errors.add("Email này không tồn tại");
            new LogDAO().saveLogALERT(request, "Tài khoản ngoài hệ thống. " + " --> " + userName, Login.class);

            new LogDAO().saveLogALERT(request, userName, Login.class);
            new LogDAO().saveLogInfo(request, "Email này không tồn tại", Login.class);
        }
        if (!errors.isEmpty()) {
            SessionUntil.set(request, "errors", errors);
            SessionUntil.set(request, "username", userName);
            if (remember != null) SessionUntil.set(request, "remem", "checked");
        } else {
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "Đăng nhập thành công");
            new LogDAO().saveLogInfo(request, "Đăng nhập thành công", Login.class);
            SessionUntil.set(request, Variable.Global.USER.toString(), user);
            String name = (String) SessionUntil.get(request, "username");
            String re = (String) SessionUntil.get(request, "remem");
            if (name != null) SessionUntil.delItem(request, "username");
            if (re != null) SessionUntil.delItem(request, "remem");
            Agency agency = new AgencyDAO().getMin(user.getProvinceID(), user.getDistrictID(), user.getWardCode());
            CookieUntil.add("tinh", agency.getProvinceID() + "", 3, response);
            CookieUntil.add("huyen", agency.getDistrictID() + "", 3, response);
            CookieUntil.add("xa", agency.getWardCode(), 3, response);
            CookieUntil.addM("failedAttempts", "0", 0, response);
            path = "/user-profile#panel21";
        }
        response.sendRedirect(path);


    }

    public static void main(String[] args) {
        System.out.println(new UserDAO().get(" and email='danlathangcho@gmail.com'", User.class, null, null).orElse(null));
    }


}