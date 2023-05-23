package vn.edu.hcmuaf.fit.controller.admin.manage.phone;

import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

import static vn.edu.hcmuaf.fit.constant.Variable.Global.USER_PERMISSION;

@WebServlet(urlPatterns = {"/admin/manage/phone"})
public class IndexHandle extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        String page = "";
        if (id != null) {
            page = "/views/admin/manage/phone/detail.jsp";
        } else {
            page = "/views/admin/manage/phone/index.jsp";
        }
        request.getRequestDispatcher(page).forward(request, response);
    }

    public static void main(String[] args) {
        String sql = " and users.permission = 'ADMIN' and (users.isDelete = 0 or users.isDelete is null)";
        sql += " and permission_action.actionId = 14";

        System.out.println(new UserDAO().list(sql, User.class, null, null, null, USER_PERMISSION));
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
