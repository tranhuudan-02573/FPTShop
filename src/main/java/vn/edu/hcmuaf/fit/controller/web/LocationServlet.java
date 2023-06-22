package vn.edu.hcmuaf.fit.controller.web;

import org.json.JSONObject;
import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.controller.api.agency.Agency;
import vn.edu.hcmuaf.fit.controller.api.agency.AgencyDAO;
import vn.edu.hcmuaf.fit.until.CookieUntil;
import vn.edu.hcmuaf.fit.until.TranportUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.net.URISyntaxException;

@WebServlet(urlPatterns = {"/save-location"})
public class LocationServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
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

            // Lưu log vào database
            LogDAO logDAO = new LogDAO();
            logDAO.saveLogInfo(request,"Get request received at LocationServlet. Tinh: " + tinh + ", Huyen: " + huyen + ", Xa: " + xa, LocationServlet.class);

        } catch (Exception e) {
            // Lưu log lỗi vào database
            LogDAO logDAO = new LogDAO();
            logDAO.saveLogInfo(request,"Error while processing get request at LocationServlet. Error message: " + e.getMessage(), LocationServlet.class);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String tinh = request.getParameter("location_tinh");
            String huyen = request.getParameter("location_huyen");
            String xa = request.getParameter("location_xa");
            if (TranportUntil.check(Integer.parseInt(tinh), Integer.parseInt(huyen), xa)) {
                CookieUntil.add("tinh", tinh, 3, response);
                CookieUntil.add("xa", xa, 3, response);
                CookieUntil.add("huyen", huyen, 3, response);
            }

            request.setCharacterEncoding("UTF-8");
            response.setContentType("application/json");

            JSONObject jsonObject = new JSONObject();
            jsonObject.put("tinh", tinh);
            response.getWriter().write(jsonObject.toString());

            // Lưu log vào database
            LogDAO logDAO = new LogDAO();
            logDAO.saveLogInfo(request,"Post request received at LocationServlet. Tinh: " + tinh + ", Huyen: " + huyen + ", Xa: " + xa, LocationServlet.class);

        } catch (Exception e) {
            // Lưu log lỗi vào database
            LogDAO logDAO = new LogDAO();
            logDAO.saveLogInfo(request,"Error while processing post request at LocationServlet. Error message: " + e.getMessage(), LocationServlet.class);
        }
    }
}
