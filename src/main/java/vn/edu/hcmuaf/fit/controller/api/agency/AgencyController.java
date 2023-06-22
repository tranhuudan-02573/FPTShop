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
import java.util.List;

@WebServlet(name = "AgencyController", value = "/AgencyController/tinh")
public class AgencyController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        List<Agency> agencies = new AgencyDAO().list(" and `enable` is true  GROUP BY ProvinceID", Agency.class, null, null, null, null);


        JSONObject jsonObject = new JSONObject();
        JSONArray jsonArray = new JSONArray();

        for (Agency agency : agencies
        ) {
            JSONObject jsonObject2 = new JSONObject();
            jsonObject2.put("ProvinceID", agency.getProvinceID());
            jsonObject2.put("ProvinceName", TranportUntil.getNameTinh(agency.getProvinceID()));
            jsonArray.put(jsonObject2);

        }

        jsonObject.put("data", jsonArray);

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write(jsonObject.toString());


    }

    public static void main(String[] args) {
        System.out.println(new AgencyDAO().list(" and `enable` is true  GROUP BY ProvinceID", Agency.class, null, null, null, null));
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    }
}
