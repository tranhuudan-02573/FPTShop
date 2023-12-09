package vn.edu.hcmuaf.fit.controller.web.user;

import vn.edu.hcmuaf.fit.config.google.GooglePojo;
import vn.edu.hcmuaf.fit.config.google.GoogleUtils;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.api.agency.Agency;
import vn.edu.hcmuaf.fit.api.agency.AgencyDAO;
import vn.edu.hcmuaf.fit.api.socialAccount.SocialAccount;
import vn.edu.hcmuaf.fit.api.socialAccount.SocialAccountDAO;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.api.users.UserDAO;
import vn.edu.hcmuaf.fit.until.CookieUntil;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;


@WebServlet("/login-google")
public class LoginGoogle extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public LoginGoogle() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String code = request.getParameter("code");
        if (code == null || code.isEmpty()) request.getRequestDispatcher("/home").forward(request, response);
        else {
            String accessToken = GoogleUtils.getToken(code);
            GooglePojo googlePojo = GoogleUtils.getUserInfo(accessToken);

            User user = UserDAO.getInstance().get(" and email='" + googlePojo.getEmail() + "' and permission='USER'", User.class, null).orElse(null);


            if (user == null) {
                SocialAccount socialAccount = new SocialAccount();
                socialAccount.setProvider("GOOGLE");
                socialAccount.setAccess_token(accessToken);
                socialAccount.setProviderId(googlePojo.getId());
                User user1 = googlePojo.toUser();
                user1.setProvinceID(261);
                user1.setDistrictID(3302);
                user1.setWardCode("450708");
                int id = UserDAO.getInstance().save2(user1);
                socialAccount.setUserId(id);
                socialAccount.setActive(false);
                int id2 = SocialAccountDAO.getInstance().save(socialAccount);
                request.setAttribute("id", id2 + "");
                request.getRequestDispatcher("/signup-google").forward(request, response);
            } else {
                SocialAccount sa = SocialAccountDAO.getInstance().get(" and userId=" + user.getId() + " and provider='GOOGLE'  ", SocialAccount.class, null).orElse(null);
                if (sa == null) {
                    SocialAccount socialAccount = new SocialAccount();
                    socialAccount.setProvider("GOOGLE");
                    socialAccount.setAccess_token(accessToken);
                    socialAccount.setProviderId(googlePojo.getId());
                    socialAccount.setUserId(user.getId());
                    if (!user.getMethod_pass()) {
                        socialAccount.setActive(false);

                    }
                    int id3 = SocialAccountDAO.getInstance().save(socialAccount);
                    request.setAttribute("id", id3);
                    request.getRequestDispatcher("/signup-google").forward(request, response);
                } else {
                    if (sa.getActive()) {
                        System.out.println("login2");
                        SessionUntil.set(request, Variable.Global.USER.toString(), user);
                        System.out.println(user);
                        Agency agency = AgencyDAO.getInstance().getMin(user.getProvinceID(), user.getDistrictID(), user.getWardCode());
                        System.out.println(agency);
                        CookieUntil.add("tinh", agency.getProvinceID() + "", 3, response);
                        CookieUntil.add("huyen", agency.getDistrictID() + "", 3, response);
                        CookieUntil.add("xa", agency.getWardCode(), 3, response);
                        SessionUntil.set(request, "type", "success");
                        SessionUntil.set(request, "message", "Đăng nhập thành công");
                        response.sendRedirect("/user-profile#panel21");

                    } else {
                        request.setAttribute("id", String.valueOf(sa.getId()));
                        request.getRequestDispatcher("/signup-google").forward(request, response);
                    }
                }


            }
        }


    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }

}