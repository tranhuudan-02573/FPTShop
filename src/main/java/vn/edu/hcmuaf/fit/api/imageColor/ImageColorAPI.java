package vn.edu.hcmuaf.fit.api.imageColor;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.google.gson.Gson;
import vn.edu.hcmuaf.fit.until.HttpUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "ImageColorAPI", value = "/api/image-color")
public class ImageColorAPI extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String id = request.getParameter("id");

        if (id != null) {

            List<ImageColor> data =   ImageColorDAO.getInstance().list(" and phone_colorId = " + id, ImageColor.class, null, null, null, null);
            String json = new Gson().toJson(data);
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write(json);
        }

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        ImageColor action = HttpUtil.of(request.getReader()).toModel(ImageColor.class);
        ImageColorDAO.getInstance().save(action);
        mapper.writeValue(response.getOutputStream(), action);
    }

    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");

        ImageColor action = HttpUtil.of(request.getReader()).toModel(ImageColor.class);
        ImageColorDAO.getInstance().update(action);
        mapper.writeValue(response.getOutputStream(), action);
    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");

        ImageColor action = HttpUtil.of(request.getReader()).toModel(ImageColor.class);
        ImageColorDAO.getInstance().delete(action);
        mapper.writeValue(response.getOutputStream(), action);
    }
}
