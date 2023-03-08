package vn.edu.hcmuaf.fit.controller.web.phone;

import org.json.JSONArray;
import org.json.JSONObject;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.dao.impl.StateDAO;
import vn.edu.hcmuaf.fit.model.common.State;
import vn.edu.hcmuaf.fit.model.phone.Phone;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "HomeDifferent1", value = "/home-different2")
public class HomeDifferent2 extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String sql = " and phone_promot.promotId =1 and phone_stateId <>" + new StateDAO().get(" and name='DA XOA'", State.class, null).get().getId();
        String page = request.getParameter("page");
        int pagen = 1;

        if (page != null) {
            pagen = Integer.parseInt(page);
        }

        List<Phone> phones = new AbstractDAO<Phone>("phones").list0(sql, Phone.class, null, null, Variable.Global.JOIN_PHONE, null, 5 * pagen, 0);

        JSONObject jo = new JSONObject();

        jo.put("page", pagen);

        jo.put("total", phones.size());
        JSONArray ja = new JSONArray();

        for (Phone p : phones
        ) {
            ja.put(p);

        }
        jo.put("phones", ja);

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write(jo.toString());
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
