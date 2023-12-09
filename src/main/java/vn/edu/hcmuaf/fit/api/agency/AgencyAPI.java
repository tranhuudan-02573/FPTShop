package vn.edu.hcmuaf.fit.api.agency;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.json.JSONObject;
import vn.edu.hcmuaf.fit.api.actions.Action;
import vn.edu.hcmuaf.fit.api.actions.ActionDAO;
import vn.edu.hcmuaf.fit.until.HttpUtil;
import vn.edu.hcmuaf.fit.until.TranportUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(value = "/api/agency")
public class AgencyAPI extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        String id = request.getParameter("id");
        Agency agency = AgencyDAO.getInstance().get(" and id= " + id, Agency.class, null).get();
        JSONObject jsonObject = new JSONObject();
        jsonObject.put("agency", new JSONObject(agency));
        jsonObject.put("tinh", TranportUntil.getNameTinh(agency.getProvinceID()));
        jsonObject.put("huyen", TranportUntil.getNameHuyen(agency.getProvinceID(),agency.getDistrictID()));
        jsonObject.put("xa", TranportUntil.getNameXa2(agency.getDistrictID(), agency.getWardCode()));
        jsonObject.put("email", agency._users().getEmail());
        response.getWriter().write(jsonObject.toString());
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {


    }

    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");

        Action action = HttpUtil.of(request.getReader()).toModel(Action.class);
          ActionDAO.getInstance().update(action);
        mapper.writeValue(response.getOutputStream(), action);
    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");

        Action action = HttpUtil.of(request.getReader()).toModel(Action.class);
          ActionDAO.getInstance().delete(action);
        mapper.writeValue(response.getOutputStream(), action);

    }

}
