package vn.edu.hcmuaf.fit.api.imageColor;

import com.google.gson.Gson;
import vn.edu.hcmuaf.fit.api.phoneColor.PhoneColor;
import vn.edu.hcmuaf.fit.api.phoneColor.PhoneColorDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "ImageColorController", value = "/image-color/list")
public class ImageColorController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String colorId = request.getParameter("colorId");
        String phoneId = request.getParameter("phoneId");
        List<ImageColor> data = new ImageColorDAO().list(" and phone_colorId = " + new PhoneColorDAO().get(" and phoneId = " + phoneId + " and colorId = " + colorId, PhoneColor.class, null).get().getId(), ImageColor.class, null, null, null, null);

        String json = new Gson().toJson(data);
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write(json);


    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
