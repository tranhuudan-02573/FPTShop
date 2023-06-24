package vn.edu.hcmuaf.fit.controller.admin.manage.cap;

import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.controller.api.caps.Cap;
import vn.edu.hcmuaf.fit.controller.api.caps.CapDAO;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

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
        Cap color = new CapDAO().get(" and cap = " + cap + " and unit = '" + unit + "'", Cap.class, null).orElse(null);

        if (color != null) {
            List<String> errors = new ArrayList<>();
            errors.add("bộ nhớ đã tồn tại");
            new LogDAO().saveLogInfo(request, "Bộ nhớ "+color.getName()+" đã tồn tại", IndexHandle.class);
            request.setAttribute("errors", errors);
            request.getRequestDispatcher("/views/admin/manage/cap/index.jsp").forward(request, response);
        } else {
            Cap color1 = new Cap();
            color1.setCap(Integer.parseInt(cap));
            color1.setUnit(unit);
            new CapDAO().insertCap(color1);
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "Thêm bộ nhớ thành công");
            new LogDAO().saveLogInfoAdmin(request, "Bộ nhớ "+color1.getName()+" thêm thành công", IndexHandle.class);
            response.sendRedirect("/admin/manage/phone/cap");
        }
    }
}
