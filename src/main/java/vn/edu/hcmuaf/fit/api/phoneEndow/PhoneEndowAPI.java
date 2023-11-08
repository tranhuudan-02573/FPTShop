package vn.edu.hcmuaf.fit.api.phoneEndow;

import com.fasterxml.jackson.databind.ObjectMapper;
import vn.edu.hcmuaf.fit.until.HttpUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(value = "/api/phone-endow")
public class PhoneEndowAPI extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        String id = request.getParameter("phoneId");
        String id2 = request.getParameter("promotId");

        if (id != null && id2 != null) {
//            PhoneEndow permissionAction = new PhonePromotDAO().get(" and phoneId=" + id + " and promotId=" + id2, PhoneEndow.class, null).get();
//            mapper.writeValue(response.getOutputStream(), permissionAction);
        } else
            mapper.writeValue(response.getOutputStream(), "{}");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        PhoneEndow permissionAction = HttpUtil.of(request.getReader()).toModel(PhoneEndow.class);
//        new PhonePromotDAO().insertPhonePromot(permissionAction);
        mapper.writeValue(response.getOutputStream(), permissionAction);
    }

    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");

        PhoneEndow permissionAction = HttpUtil.of(request.getReader()).toModel(PhoneEndow.class);
//        if (new PhonePromotDAO().updatePromot(permissionAction)) {
//            mapper.writeValue(response.getOutputStream(), permissionAction);
//        } else {
//            mapper.writeValue(response.getOutputStream(), "{}");
//        }

    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        PhoneEndow permissionAction = HttpUtil.of(request.getReader()).toModel(PhoneEndow.class);
//        new PhonePromotDAO().deletePhonePromot(permissionAction);
        mapper.writeValue(response.getOutputStream(), "{}");
    }

}
