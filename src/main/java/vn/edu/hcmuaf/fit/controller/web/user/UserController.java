package vn.edu.hcmuaf.fit.controller.web.user;

import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.controller.web.phone.PhoneDetailController;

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
        new LogDAO().saveLogInfo(request, " Vào trang user", UserController.class);

        request.getRequestDispatcher("/views/web/user.jsp").forward(request, response);
    }

}
