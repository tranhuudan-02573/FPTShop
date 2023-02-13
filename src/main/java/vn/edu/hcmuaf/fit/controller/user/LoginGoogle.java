package vn.edu.hcmuaf.fit.controller.user;

import vn.edu.hcmuaf.fit.common.GooglePojo;
import vn.edu.hcmuaf.fit.common.GoogleUtils;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.dao.impl.UserDAO;
import vn.edu.hcmuaf.fit.model.user.User;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.RequestDispatcher;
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

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String code = request.getParameter("code");

        if (code == null || code.isEmpty()) {
            RequestDispatcher dis = request.getRequestDispatcher("/home?page=1&different=moi");
            dis.forward(request, response);
        } else {
            String accessToken = GoogleUtils.getToken(code);
            GooglePojo googlePojo = GoogleUtils.getUserInfo(accessToken);
            System.out.println(googlePojo);
            User user = new UserDAO().get(" and email='" + googlePojo.getEmail() + "' and method='GOOGLE'", User.class, null).orElse(null);
            if (user == null) {
                User user1 = new User();
                user1.setAvatar(googlePojo.getPicture());
                user1.setEmail(googlePojo.getEmail());
                user1.setName(googlePojo.getName());
                user1.setMethod(Variable.Global.GOOGLE.toString());
                user1.setPermission(Variable.Global.USER.toString());
                user1.setUserState("CHUA ACTIVE");
                user1.setActive(false);
                new UserDAO().save(user1);
                request.setAttribute("email", googlePojo.getEmail());
                request.getRequestDispatcher("signup-google").forward(request, response);
            } else {
                if (user.isActive()) {
                    user.setUserState("DANG HOAT DONG");
                    SessionUntil.set(request, Variable.Global.USER.toString(), user);
//                    SessionUntil.set(request, Variable.Global.TYPE.toString(), "success");
                    request.setAttribute("type", "success");
                    request.setAttribute("message", " dang nhap thanh cong");
//                    SessionUntil.set(request, Variable.Global.MESSAGE.toString(), "dang nhap thanh cong");
                    request.getRequestDispatcher("/home?page=1&different=moi").forward(request, response);
                } else {
                    request.setAttribute("email", googlePojo.getEmail());
                    request.getRequestDispatcher("signup-google").forward(request, response);
                }
            }
        }

    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

}
