package vn.edu.hcmuaf.fit.controller.admin.manage.vendor;

import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.controller.api.vendor.Vendor;
import vn.edu.hcmuaf.fit.controller.api.vendor.VendorDAO;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(urlPatterns = {"/admin/manage/vendor"})
public class IndexHandle extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        request.getRequestDispatcher("/views/admin/manage/vendor/index.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String address = request.getParameter("address");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        Vendor color = new VendorDAO().get(" and name = '" + name + "'", Vendor.class, null).orElse(null);

        if (color != null) {
            List<String> errors = new ArrayList<>();
            errors.add(" nhà cung cấp đã tồn tại");
            new LogDAO().saveLogInfoAdmin(request, "nhà cung cấp đã tồn tại", IndexHandle.class);
            request.setAttribute("errors", errors);
            request.setAttribute("address", address);
            request.setAttribute("phone", phone);
            request.setAttribute("email", email);
            request.getRequestDispatcher("/views/admin/manage/vendor/index.jsp").forward(request, response);
        } else {
            Vendor color1 = new Vendor();
            color1.setName(name);
            color1.setAddress(address);
            color1.setPhone(phone);
            color1.setEmail(email);
            new VendorDAO().save(color1);
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "Thêm nhà cung cấp thành công");
            new LogDAO().saveLogInfoAdmin(request, "Thêm nhà cung cấp thành công", IndexHandle.class);

            response.sendRedirect("/admin/manage/phone/vendor");
        }
    }
}
