package vn.edu.hcmuaf.fit.controller.admin.user;

import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.until.CookieUntil;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;

@WebServlet(urlPatterns = {"/logout/admin"})
public class Logout extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) SessionUntil.get(request, Variable.Global.ADMIN.toString());
        if (user != null) {
            SessionUntil.delItem(request, Variable.Global.ADMIN.toString());
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "Đăng xuất thành công");
            CookieUntil.add("username2", "", 0, response);
            CookieUntil.add("password2", "", 0, response);

        }
        response.sendRedirect("/login/admin");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
