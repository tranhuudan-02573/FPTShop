package vn.edu.hcmuaf.fit.controller.web.user;

import vn.edu.hcmuaf.fit.common.LogDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(urlPatterns = {"/signup-google"})
public class SignUp extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = (String) request.getAttribute("id");
        request.setAttribute("id", id);


        new LogDAO().saveLogInfo(request, "vào trang đăng ký số diện thoại khi đăng nhập bằng email", SignUp.class);

        request.getRequestDispatcher("/views/web/signin.jsp").forward(request, response);

    }


}
