package vn.edu.hcmuaf.fit.api.specType;

import com.fasterxml.jackson.databind.ObjectMapper;
import vn.edu.hcmuaf.fit.until.HttpUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(value = "/api/spec-type")
public class SpecTypeAPI extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        String id = request.getParameter("id");

        if (id != null) {
            SpecType users = SpecTypeDAO.getInstance().get(" and id= " + id, SpecType.class, null).get();
            mapper.writeValue(response.getOutputStream(), users);
        } else
            mapper.writeValue(response.getOutputStream(), "{}");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        SpecType specType = HttpUtil.of(request.getReader()).toModel(SpecType.class);
        SpecTypeDAO.getInstance().insertSpecType(specType);
        mapper.writeValue(response.getOutputStream(), specType);
    }

    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        SpecType specType = HttpUtil.of(request.getReader()).toModel(SpecType.class);
        SpecTypeDAO.getInstance().updateSpecType(specType);
        mapper.writeValue(response.getOutputStream(), specType);
    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        SpecType specType = HttpUtil.of(request.getReader()).toModel(SpecType.class);
        SpecTypeDAO.getInstance().deleteSpecType(specType);
        mapper.writeValue(response.getOutputStream(), specType);
    }

}
