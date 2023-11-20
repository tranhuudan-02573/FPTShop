package vn.edu.hcmuaf.fit.api.endows;

import com.fasterxml.jackson.databind.ObjectMapper;
import vn.edu.hcmuaf.fit.api.promots.Promot;
import vn.edu.hcmuaf.fit.api.promots.PromotDAO;
import vn.edu.hcmuaf.fit.until.HttpUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(value = "/api/endow")
public class EndowAPI extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        String id = request.getParameter("id");

        if (id != null) {
            Promot users = PromotDAO.getInstance().get(" and id= " + id, Promot.class, null).get();
            mapper.writeValue(response.getOutputStream(), users);
        } else
            mapper.writeValue(response.getOutputStream(), "{}");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        Promot promot = HttpUtil.of(request.getReader()).toModel(Promot.class);
        PromotDAO.getInstance().insertPromot(promot);
        mapper.writeValue(response.getOutputStream(), promot);
    }

    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        Promot promot = HttpUtil.of(request.getReader()).toModel(Promot.class);
        PromotDAO.getInstance().updatePromot(promot);
        mapper.writeValue(response.getOutputStream(), promot);
    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        Promot promot = HttpUtil.of(request.getReader()).toModel(Promot.class);
        PromotDAO.getInstance().deletePromot(promot);
        mapper.writeValue(response.getOutputStream(), promot);
    }

}
