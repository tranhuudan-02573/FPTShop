package vn.edu.hcmuaf.fit.controller.admin.manage.spectype;

import vn.edu.hcmuaf.fit.api.specType.SpecType;
import vn.edu.hcmuaf.fit.api.specType.SpecTypeDAO;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(urlPatterns = {"/admin/manage/phone/spectype"})
public class IndexHandle extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        String page = "";
        if (id != null) {
            page = "/views/admin/manage/spectype2/index.jsp";
        } else {
            page = "/views/admin/manage/spectype/index.jsp";
        }
        request.getRequestDispatcher(page).forward(request, response);


    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");

        SpecType color = SpecTypeDAO.getInstance()
                .get(" and name = '" + name + "'", SpecType.class, null).orElse(null);

        if (color != null) {
            List<String> errors = new ArrayList<>();
            errors.add(" loại thông số đã tồn tại");
            request.setAttribute("errors", errors);
            request.getRequestDispatcher("/views/admin/manage/spectype/index.jsp").forward(request, response);
        } else {
            SpecType color1 = new SpecType();
            color1.setName(name);
            SpecTypeDAO.getInstance().insertSpecType(color1);
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "Thêm loại thông số thành công");
            response.sendRedirect("/admin/manage/phone/spectype");
        }
    }
}
