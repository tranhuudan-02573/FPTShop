package vn.edu.hcmuaf.fit.controller.admin.manage.user;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(urlPatterns = {"/admin/manage/user/edit"})
public class EditHandle extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

//        String userId = request.getParameter("userId");
//        String actionId = request.getParameter("actionId");
//        PermissionAction permissionAction = new PermissionActionDAO().get(" and userId=" + userId + " and actionId=" + actionId, PermissionAction.class, null).get();
//        request.setAttribute("p", permissionAction);
//        page = "/views/admin/manage/permissionAction/edit.jsp";

        request.getRequestDispatcher("/views/admin/manage/user/edit.jsp").forward(request, response);


    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
