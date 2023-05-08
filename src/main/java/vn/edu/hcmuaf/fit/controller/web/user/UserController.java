package vn.edu.hcmuaf.fit.controller.web.user;

import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(urlPatterns = {"/user-profile"})
public class UserController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) SessionUntil.get(request, "USER");
        if (user == null)
            response.sendRedirect("/home#show");
        else
            request.getRequestDispatcher("/views/web/user.jsp#panel21").forward(request, response);
    }

}
