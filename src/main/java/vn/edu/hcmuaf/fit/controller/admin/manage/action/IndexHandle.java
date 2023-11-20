package vn.edu.hcmuaf.fit.controller.admin.manage.action;

import vn.edu.hcmuaf.fit.api.actions.Action;
import vn.edu.hcmuaf.fit.api.actions.ActionDAO;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(urlPatterns = {"/admin/manage/action"})
public class IndexHandle extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        List<Action> users = ActionDAO.getInstance().list("", Action.class, null, null, null, null);
        request.setAttribute("actions", users);
        request.getRequestDispatcher("/views/admin/manage/action/index.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("code").toUpperCase();
        String group = request.getParameter("group");
        Action color = new ActionDAO().get(" and code = '" + name + "'", Action.class, null).orElse(null);

        if (color != null) {
            List<String> errors = new ArrayList<>();
            errors.add(" Màu đã tồn tại");
            request.setAttribute("errors", errors);
            request.setAttribute("group", group);
            request.getRequestDispatcher("/views/admin/manage/action/index.jsp").forward(request, response);
        } else {
            Action color1 = new Action();
            color1.setCode(name);
            color1.setGroup(group);
            new ActionDAO().save(color1);
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "Thêm quyền thành công");
            response.sendRedirect("/admin/manage/phone/action");
        }
    }
}
