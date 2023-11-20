package vn.edu.hcmuaf.fit.controller.admin.manage.vendor;

import vn.edu.hcmuaf.fit.api.vendor.Vendor;
import vn.edu.hcmuaf.fit.api.vendor.VendorDAO;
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
        Vendor color = VendorDAO.getInstance().get(" and name = '" + name + "'", Vendor.class, null).orElse(null);

        if (color != null) {
            List<String> errors = new ArrayList<>();
            errors.add(" nhà cung cấp đã tồn tại");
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
            VendorDAO.getInstance().save(color1);
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "Thêm nhà cung cấp thành công");
            response.sendRedirect("/admin/manage/phone/vendor");
        }
    }
}
