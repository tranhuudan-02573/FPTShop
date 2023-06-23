package vn.edu.hcmuaf.fit.controller.web.user;

import com.restfb.types.User;
import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.common.RestFB;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.controller.api.agency.Agency;
import vn.edu.hcmuaf.fit.controller.api.agency.AgencyDAO;
import vn.edu.hcmuaf.fit.controller.api.socialAccount.SocialAccount;
import vn.edu.hcmuaf.fit.controller.api.socialAccount.SocialAccountDAO;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;
import vn.edu.hcmuaf.fit.until.CookieUntil;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/login-facebook")
public class LoginFacebook extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public LoginFacebook() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String code = request.getParameter("code");

        if (code == null || code.isEmpty()) {
            RequestDispatcher dis = request.getRequestDispatcher("/home");
            dis.forward(request, response);
        } else {
            String accessToken = RestFB.getToken(code);
            User user2 = RestFB.getUserInfo(accessToken);
            System.out.println(user2.getEmail());
            vn.edu.hcmuaf.fit.controller.api.users.User user = new UserDAO().get(" and email='" + user2.getEmail() + "'", vn.edu.hcmuaf.fit.controller.api.users.User.class, null).orElse(null);

            if (user == null) {
                SocialAccount socialAccount = new SocialAccount();
                socialAccount.setProvider("FACEBOOK");
                socialAccount.setAccess_token(accessToken);
                socialAccount.setProviderId(user2.getId());

                vn.edu.hcmuaf.fit.controller.api.users.User user1 = new vn.edu.hcmuaf.fit.controller.api.users.User();
                user1.setEmail(user2.getEmail());
                user1.setName(user2.getFirstName() + " " + user2.getLastName());
                user1.setAvatar(user2.getPicture().getUrl());
                user1.setEnable(true);
                user1.setActive(false);
                user1.setPermission("USER");
                user1.setIsDelete(false);
                user1.setMethod_pass(false);
                user1.setProvinceID(261);
                user1.setDistrictID(3302);
                user1.setWardCode("450708");
                int id = new UserDAO().save2(user1);
                socialAccount.setUserId(id);
                socialAccount.setActive(false);
                int id2 = new SocialAccountDAO().save(socialAccount);
                request.setAttribute("id", id2);
                request.getRequestDispatcher("/signup-google").forward(request, response);

            } else {
                SocialAccount sa = new SocialAccountDAO().get(" and userId=" + user.getId() + " and provider='FACEBOOK'  ", SocialAccount.class, null).orElse(null);
                if (sa == null) {
                    SocialAccount socialAccount = new SocialAccount();
                    socialAccount.setProvider("FACEBOOK");
                    socialAccount.setAccess_token(accessToken);
                    socialAccount.setProviderId(user2.getId());
                    socialAccount.setUserId(user.getId());
                    if (!user.getMethod_pass()) {
                        socialAccount.setActive(false);
                    } else {
                        socialAccount.setActive(true);
                    }
                    int id3 = new SocialAccountDAO().save(socialAccount);
                    request.setAttribute("id", id3);
                    request.getRequestDispatcher("/signup-google").forward(request, response);
                } else {
                    if (sa.getActive()) {
                        SessionUntil.set(request, Variable.Global.USER.toString(), user);

                        Agency agency = new AgencyDAO().getMin(user.getProvinceID(), user.getDistrictID(), user.getWardCode());

                        CookieUntil.add("tinh", agency.getProvinceID() + "", 3, response);
                        CookieUntil.add("huyen", agency.getDistrictID() + "", 3, response);
                        CookieUntil.add("xa", agency.getWardCode(), 3, response);
                        SessionUntil.set(request, "type", "success");
                        SessionUntil.set(request, "message", "Đăng nhập thành công");
                        response.sendRedirect("/user-profile#panel21");

                    } else {
                        request.setAttribute("id", sa.getId() + "");
                        request.getRequestDispatcher("/signup-google").forward(request, response);
                    }
                }


            }
        }

    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}