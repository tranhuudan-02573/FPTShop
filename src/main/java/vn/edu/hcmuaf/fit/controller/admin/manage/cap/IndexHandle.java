package vn.edu.hcmuaf.fit.controller.admin.manage.cap;

import vn.edu.hcmuaf.fit.api.caps.Cap;
import vn.edu.hcmuaf.fit.api.caps.CapDAO;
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

@WebServlet(urlPatterns = {"/admin/manage/phone/cap"})
public class IndexHandle extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/views/admin/manage/cap/index.jsp").forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String cap = request.getParameter("cap").toUpperCase();
        String unit = request.getParameter("unit");
        Optional<Cap> color = CapDAO.getInstance().get(" and cap = " + cap + " and unit = '" + unit + "'", Cap.class, null);

        if (color.isPresent()) {
            List<String> errors = new ArrayList<>();
            errors.add("bộ nhớ đã tồn tại");
            request.setAttribute("errors", errors);
            request.getRequestDispatcher("/views/admin/manage/cap/index.jsp").forward(request, response);
        } else {
            Cap color1 = new Cap();
            color1.setCap(Integer.parseInt(cap));
            color1.setUnit(unit);
            CapDAO.getInstance().insertCap(color1);
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "Thêm bộ nhớ thành công");
            response.sendRedirect("/admin/manage/phone/cap");
        }
    }
}
