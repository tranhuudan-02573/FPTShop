package vn.edu.hcmuaf.fit.api.agency;

import org.json.JSONArray;
import org.json.JSONObject;
import vn.edu.hcmuaf.fit.until.TranportUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/AgencyController/xa"})
public class AgencyController3 extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String huyen = request.getParameter("huyen");

        List<Agency> agencies =   AgencyDAO.getInstance().list(" and DistrictID = " + huyen, Agency.class, null, null, null, null);
        JSONObject jsonObject = new JSONObject();
        JSONArray jsonArray = new JSONArray();

        for (Agency agency : agencies
        ) {
            JSONObject jsonObject2 = new JSONObject();
            jsonObject2.put("WardCode", agency.getWardCode());
            jsonObject2.put("WardName", TranportUntil.getNameXa(agency.getProvinceID(), agency.getDistrictID(), agency.getWardCode()));
            jsonArray.put(jsonObject2);

        }

        jsonObject.put("data", jsonArray);

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write(jsonObject.toString());


    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
