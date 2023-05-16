package vn.edu.hcmuaf.fit.controller.web;

import org.json.JSONObject;
import vn.edu.hcmuaf.fit.controller.api.agency.Agency;
import vn.edu.hcmuaf.fit.controller.api.agency.AgencyDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(urlPatterns = {"/save-location"})
public class LocationServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        String huyen = request.getParameter("huyen");
        String xa = request.getParameter("xa");
        String tinh = request.getParameter("tinh");

        Agency agency = new AgencyDAO().getMin(Integer.parseInt(tinh), Integer.parseInt(huyen), xa);

        JSONObject jsonObject = new JSONObject();
        jsonObject.put("huyen", agency.getDistrictID());
        jsonObject.put("tinh", agency.getProvinceID());
        jsonObject.put("xa", agency.getWardCode());

        response.getWriter().write(jsonObject.toString());


    }

}
