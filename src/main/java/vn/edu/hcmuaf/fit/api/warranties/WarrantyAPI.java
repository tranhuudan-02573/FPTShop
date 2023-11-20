package vn.edu.hcmuaf.fit.api.warranties;

import com.fasterxml.jackson.databind.ObjectMapper;
import vn.edu.hcmuaf.fit.until.HttpUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "WarrantyAPI", value = "/api/warranty")
public class WarrantyAPI extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        Warranty action = HttpUtil.of(request.getReader()).toModel(Warranty.class);
        WarrantyDAO.getInstance().save(action);
        mapper.writeValue(response.getOutputStream(), action);
    }

    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");

        Warranty action = HttpUtil.of(request.getReader()).toModel(Warranty.class);
        WarrantyDAO.getInstance().update(action);
        mapper.writeValue(response.getOutputStream(), action);
    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");

        Warranty action = HttpUtil.of(request.getReader()).toModel(Warranty.class);
        WarrantyDAO.getInstance().delete(action);
        mapper.writeValue(response.getOutputStream(), action);
    }
}
