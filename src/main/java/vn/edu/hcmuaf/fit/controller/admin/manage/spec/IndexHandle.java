package vn.edu.hcmuaf.fit.controller.admin.manage.spec;

import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.controller.api.specs.Spec;
import vn.edu.hcmuaf.fit.controller.api.specs.SpecDAO;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(urlPatterns = {"/admin/manage/phone/spec"})
public class IndexHandle extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/views/admin/manage/spec/index.jsp").forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String specTypeId = request.getParameter("specTypeId");

        Spec color = new SpecDAO().get(" and name = '" + name + "' and spec_typeId = " + specTypeId, Spec.class, null).orElse(null);

        if (color != null) {
            List<String> errors = new ArrayList<>();
            errors.add(" thông số đã tồn tại");
            new LogDAO().saveLogInfoAdmin(request,String.format("Thông số %s ở loại thông số id %s đã tồn tại", color.getName(), specTypeId), IndexHandle.class);

            request.setAttribute("errors", errors);
            request.setAttribute("type", specTypeId);
            request.getRequestDispatcher("/views/admin/manage/spec/index.jsp").forward(request, response);
        } else {
            Spec color1 = new Spec();
            color1.setName(name);
            color1.setSpec_typeId(Integer.parseInt(specTypeId));
            new SpecDAO().insertSpec(color1);
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "Thêm thông số thành công");
            new LogDAO().saveLogInfoAdmin(request,String.format("Thông số %s ở loại thông số id %s đã thêm", color1.getName(), specTypeId),IndexHandle.class);

            response.sendRedirect("/admin/manage/phone/spec");
        }
    }
}
