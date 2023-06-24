package vn.edu.hcmuaf.fit.controller.admin.manage.color;

import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.controller.api.colors.Color;
import vn.edu.hcmuaf.fit.controller.api.colors.ColorDAO;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(urlPatterns = {"/admin/manage/phone/color"})
public class IndexHandle extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/views/admin/manage/color/index.jsp").forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        Color color = new ColorDAO().get(" and name = '" + name + "'", Color.class, null).orElse(null);

        if (color != null) {
            List<String> errors = new ArrayList<>();
            errors.add(" Màu đã tồn tại");
            new LogDAO().saveLogInfo(request, String.format("Màu %s đã tồn tại", color.getName()), IndexHandle.class);
            request.setAttribute("errors", errors);
            request.getRequestDispatcher("/views/admin/manage/color/index.jsp").forward(request, response);
        } else {
            Color color1 = new Color();
            color1.setName(name);
            new ColorDAO().insertColor(color1);
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "Thêm màu thành công");
            new LogDAO().saveLogInfoAdmin(request, String.format("Màu %s đã thành công", color1.getName()), IndexHandle.class);
            response.sendRedirect("/admin/manage/phone/color");
        }

    }
}
