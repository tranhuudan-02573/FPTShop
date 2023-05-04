package vn.edu.hcmuaf.fit.controller.web.user;

import org.mindrot.jbcrypt.BCrypt;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "Pass", value = "/pass")
public class Pass extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String mail = (String) SessionUntil.get(request, "PASS");
        User user = new UserDAO().get(" and email = '" + mail + "'", User.class, null).get();
        request.setAttribute("user", user);
        request.getRequestDispatcher("/views/web/signin.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String pass = request.getParameter("pass");
        String page = "";
        String mail = (String) SessionUntil.get(request, "PASS");
        if (mail.equals(email)) {

            User user = new UserDAO().get(" and email='" + email + "'", User.class, null).get();
            new UserDAO().updatePass(user, BCrypt.hashpw(pass, BCrypt.gensalt(10)));
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "da cap nhat thanh cong");
            SessionUntil.delItem(request, Variable.Global.USER.toString());
            SessionUntil.set(request, Variable.Global.USER.toString(), user);
        } else {
            SessionUntil.set(request, "message", "lỗi email");
            SessionUntil.set(request, "type", "error");
        }

        response.sendRedirect("/user-profile");
    }
}
