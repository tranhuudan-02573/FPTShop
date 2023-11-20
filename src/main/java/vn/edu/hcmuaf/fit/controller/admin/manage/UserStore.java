package vn.edu.hcmuaf.fit.controller.admin.manage;

import vn.edu.hcmuaf.fit.api.users.UserDAO;
import vn.edu.hcmuaf.fit.api.users.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(value = "/admin/system/store/user-store")
public class UserStore extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("users", UserDAO.getInstance().list(" and isDelete=true", User.class, null, null, null, null));
        request.getRequestDispatcher("/views/admin/store/user.jsp").forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
