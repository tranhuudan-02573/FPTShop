package vn.edu.hcmuaf.fit.controller.admin.manage.color;

import vn.edu.hcmuaf.fit.api.colors.Color;
import vn.edu.hcmuaf.fit.api.colors.ColorDAO;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

@WebServlet(urlPatterns = {"/admin/manage/phone/color"})
public class IndexHandle extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/views/admin/manage/color/index.jsp").forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        Optional<Color> color = ColorDAO.getInstance()
                .get(" and name = '" + name + "'", Color.class, null);

        if (color.isPresent()) {
            List<String> errors = new ArrayList<>();
            errors.add(" Màu đã tồn tại");
            request.setAttribute("errors", errors);
            request.getRequestDispatcher("/views/admin/manage/color/index.jsp").forward(request, response);
        } else {
            Color color1 = new Color();
            color1.setName(name);
            ColorDAO.getInstance().insertColor(color1);
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "Thêm màu thành công");
            response.sendRedirect("/admin/manage/phone/color");
        }

    }
}
