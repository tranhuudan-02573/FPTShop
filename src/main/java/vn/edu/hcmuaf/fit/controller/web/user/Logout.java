package vn.edu.hcmuaf.fit.controller.web.user;

import vn.edu.hcmuaf.fit.config.logs.LogDAO;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.until.CookieUntil;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "logout", value = "/logout")
public class Logout extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) SessionUntil.get(request, Variable.Global.USER.toString());
        if (user != null) {
            SessionUntil.delItem(request, Variable.Global.USER.toString());
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "Đăng xuất thành công");
            SessionUntil.delItem(request, "CART");
            CookieUntil.add("username", "", 0, response);
            CookieUntil.add("password", "", 0, response);

        }
        LogDAO.getInstance()
                .saveLogInfo(request, " thoát", Logout.class);
        response.sendRedirect("/home");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
