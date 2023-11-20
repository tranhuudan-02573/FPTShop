package vn.edu.hcmuaf.fit.controller.admin.manage.phone.phonepromot;

import vn.edu.hcmuaf.fit.api.phonePromot.PhonePromot;
import vn.edu.hcmuaf.fit.api.phonePromot.PhonePromotDAO;
import vn.edu.hcmuaf.fit.api.phones.Phone;
import vn.edu.hcmuaf.fit.api.phones.PhoneDAO;
import vn.edu.hcmuaf.fit.api.promots.Promot;
import vn.edu.hcmuaf.fit.api.promots.PromotDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet(urlPatterns = {"/admin/manage/phone/phonepromot/edit"})
public class EditHandle extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String phoneId = request.getParameter("phoneId");
        String promotId = request.getParameter("promotId");
        if (phoneId != null && promotId != null) {

            PhonePromot phoneCap = PhonePromotDAO.getInstance().get(" and phoneId=" + phoneId + " and promotId=" + promotId, PhonePromot.class, null).get();
            request.setAttribute("ppromot", phoneCap);
            Phone phone = PhoneDAO.getInstance().get(" and id= " + phoneId, Phone.class, null).get();
            request.setAttribute("phone", phone);
            Map<String, List<Object>> map = new HashMap<>();
            List<Object> obs = new ArrayList<>(PhonePromotDAO.getInstance().listValue(" promotId ", " and phoneId=" + phone.getId(), Integer.class));
            map.put("id", obs);
            List<Promot> actions1 = PromotDAO.getInstance().list(" and id not in (<id>)", Promot.class, null, null, map, null);
            actions1.add(phoneCap._promot());
            request.setAttribute("promots", actions1);
        }


        request.getRequestDispatcher("/views/admin/manage/phonepromot/edit.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
