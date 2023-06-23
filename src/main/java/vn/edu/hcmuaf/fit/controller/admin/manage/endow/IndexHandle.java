package vn.edu.hcmuaf.fit.controller.admin.manage.endow;

import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.controller.api.endows.Endow;
import vn.edu.hcmuaf.fit.controller.api.endows.EndowDAO;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(urlPatterns = {"/admin/manage/phone/endow"})
public class IndexHandle extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/views/admin/manage/endow/index.jsp").forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        Endow color = new EndowDAO().get(" and name = '" + name + "'", Endow.class, null).orElse(null);

        if (color != null) {
            List<String> errors = new ArrayList<>();
            errors.add(" ưu đãi đã tồn tại");
            new LogDAO().saveLogInfoAdmin(request, String.format("Ưu đãi %s đã tồn tại", color.getName()), IndexHandle.class);
            request.setAttribute("errors", errors);
            request.getRequestDispatcher("/views/admin/manage/endow/index.jsp").forward(request, response);
        } else {
            Endow color1 = new Endow();
            color1.setName(name);
            new EndowDAO().save(color1);
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "Thêm ưu đãi thành công");
            new LogDAO().saveLogInfoAdmin(request, String.format("Ưu đãi %s đã thêm thành công", color.getName()), IndexHandle.class);
            response.sendRedirect("/admin/manage/phone/endow");
        }
    }
}
