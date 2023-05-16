package vn.edu.hcmuaf.fit.controller.api.agency;

import org.json.JSONArray;
import org.json.JSONObject;
import vn.edu.hcmuaf.fit.until.TranportUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.net.URISyntaxException;
import java.util.List;

@WebServlet(urlPatterns = {"/AgencyController/huyen"})
public class AgencyController2 extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String tinh = request.getParameter("tinh");
        List<Agency> agencies = new AgencyDAO().list(" and ProvinceID = " + tinh + "  GROUP BY DistrictID", Agency.class, null, null, null, null);


        JSONObject jsonObject = new JSONObject();
        JSONArray jsonArray = new JSONArray();

        for (Agency agency : agencies
        ) {
            JSONObject jsonObject2 = new JSONObject();
            jsonObject2.put("DistrictID", agency.getDistrictID());
            try {
                jsonObject2.put("DistrictName", TranportUntil.getNameHuyen(request, agency.getProvinceID(), agency.getDistrictID()));
            } catch (URISyntaxException e) {
                throw new RuntimeException(e);
            }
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
