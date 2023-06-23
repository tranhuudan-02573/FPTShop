package vn.edu.hcmuaf.fit.controller.admin.manage.agency;

import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.controller.api.agency.Agency;
import vn.edu.hcmuaf.fit.controller.api.agency.AgencyDAO;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(urlPatterns = {"/admin/manage/agency"})
public class IndexHandle extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String id = request.getParameter("id");
        if (id != null)
            request.getRequestDispatcher("/views/admin/manage/agency/detail.jsp").forward(request, response);
        else
            request.getRequestDispatcher("/views/admin/manage/agency/index.jsp").forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String userId = request.getParameter("userId");
        String email = request.getParameter("email");
        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String enable = request.getParameter("enable");
        String location_tinh = request.getParameter("location_tinh");
        String location_huyen = request.getParameter("location_huyen");
        String location_xa = request.getParameter("location_xa");

        List<String> errors = new ArrayList<>();

        Agency agency = new AgencyDAO().get(" and ProvinceID = " + location_tinh + " and DistrictID = " + location_huyen + " and WardCode = '" + location_xa + "' and address = '" + address + "'", Agency.class, null).orElse(null);

        if (agency == null) {

            Agency agency1 = new Agency();
            agency1.setUserId(Integer.parseInt(userId));
            agency1.setEmail(email);
            agency1.setName(name);
            agency1.setPhone(phone);
            agency1.setAddress(address);
            agency1.setEnable(Boolean.parseBoolean(enable));
            agency1.setProvinceID(Integer.parseInt(location_tinh));
            agency1.setDistrictID(Integer.parseInt(location_huyen));
            agency1.setWardCode(location_xa);

            new AgencyDAO().save(agency1);
            SessionUntil.set(request, "message", "Thêm chi nhánh thành công");
            SessionUntil.set(request, "type", "success");
            new LogDAO().saveLogInfoAdmin(request, "Thêm thành công chi nhánh "+agency1.getName(), IndexHandle.class);
            response.sendRedirect("/admin/manage/agency");

        } else {
            request.setAttribute("userId", userId);
            request.setAttribute("email", email);
            request.setAttribute("name", name);
            request.setAttribute("phone", phone);
            request.setAttribute("address", address);
            request.setAttribute("location_tinh", location_tinh);
            request.setAttribute("location_huyen", location_huyen);
            request.setAttribute("location_xa", location_xa);
            errors.add("chi nhánh đã tồn tại");
            new LogDAO().saveLogInfoAdmin(request,"Chi nhánh "+agency.getName()+" đã tồn tại", IndexHandle.class);
            request.setAttribute("errors", errors);
            request.getRequestDispatcher("/views/admin/manage/agency/index.jsp").forward(request, response);

        }
    }
}
