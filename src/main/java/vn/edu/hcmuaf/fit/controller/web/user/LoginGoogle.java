package vn.edu.hcmuaf.fit.controller.web.user;

import vn.edu.hcmuaf.fit.common.GooglePojo;
import vn.edu.hcmuaf.fit.common.GoogleUtils;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.controller.api.socialAccount.SocialAccount;
import vn.edu.hcmuaf.fit.controller.api.socialAccount.SocialAccountDAO;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Optional;


@WebServlet("/login-google")
public class LoginGoogle extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public LoginGoogle() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String code = request.getParameter("code");
        String page = "";
        if (code == null || code.isEmpty()) {
            RequestDispatcher dis = request.getRequestDispatcher("/home?page=1&different=moi");
            dis.forward(request, response);
        } else {
            String accessToken = GoogleUtils.getToken(code);
            GooglePojo googlePojo = GoogleUtils.getUserInfo(accessToken);

            User user = new UserDAO().get(" and email='" + googlePojo.getEmail() + "'", User.class, null).orElse(null);
            Optional<SocialAccount> sa = new SocialAccountDAO().get(" and userId=" + user.getId() + " and provider='GOOGLE'  ", SocialAccount.class, null);


            if (sa.isPresent()) {

                if (sa.get().getActive()) {

                    SessionUntil.set(request, Variable.Global.USER.toString(), user);
                    SessionUntil.set(request, "type", "success");
                    SessionUntil.set(request, "message", " dang nhap thanh cong");
                    page = "/home?page=1&different=moi";
                } else {
                    SessionUntil.set(request, "GOOGLE", sa.get().getId());
                    page = "/signup-google";
                }


            } else {
                SocialAccount socialAccount = new SocialAccount();
                socialAccount.setProvider("GOOGLE");
                socialAccount.setAccess_token(accessToken);
                socialAccount.setActive(false);
                if (user != null) {
                    user.setActive(true);
                    new UserDAO().update(user);
                    socialAccount.setUserId(user.getId());
                } else {
                    user = new User();
                    user.setAvatar(googlePojo.getPicture());
                    user.setEmail(googlePojo.getEmail());
                    user.setName(googlePojo.getName());
                    user.setPermission(Variable.Global.USER.toString());
                    user.setEnable(true);
                    user.setMethod_pass(false);
                    user.setActive(false);
                    user.setIsDelete(false);
                    user.setEnable(true);
                    int id = new UserDAO().save2(user);
                    socialAccount.setUserId(id);
                }
                int id = new SocialAccountDAO().save(socialAccount);
                SessionUntil.set(request, "GOOGLE", id);
                page = "/signup-google";
            }

        }
        response.sendRedirect(page);

    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

}