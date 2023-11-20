package vn.edu.hcmuaf.fit.api.specs;

import com.fasterxml.jackson.databind.ObjectMapper;
import vn.edu.hcmuaf.fit.until.HttpUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(value = "/api/spec")
public class SpecAPI extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        String id = request.getParameter("id");

        if (id != null) {
            Spec users = SpecDAO.getInstance().get(" and id= " + id, Spec.class, null).get();
            mapper.writeValue(response.getOutputStream(), users);
        } else
            mapper.writeValue(response.getOutputStream(), "{}");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        Spec spec = HttpUtil.of(request.getReader()).toModel(Spec.class);
        SpecDAO.getInstance().insertSpec(spec);
        mapper.writeValue(response.getOutputStream(), spec);
    }

    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        Spec spec = HttpUtil.of(request.getReader()).toModel(Spec.class);
        SpecDAO.getInstance().updateSpec(spec);
        mapper.writeValue(response.getOutputStream(), spec);
    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        Spec spec = HttpUtil.of(request.getReader()).toModel(Spec.class);
        SpecDAO.getInstance().deleteSpec(spec);
        mapper.writeValue(response.getOutputStream(), spec);
    }

}
