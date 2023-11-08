package vn.edu.hcmuaf.fit.api.phones;

import com.google.gson.Gson;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "PhoneController", value = "/api/phone/review")
public class PhoneController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String star = request.getParameter("star");
        String phoneId = request.getParameter("phoneId");

        Phone phone = new PhoneDAO().get("and id = " + phoneId, Phone.class, null).get();

        String json = new Gson().toJson(phone.toReviewView(Integer.parseInt(star)));
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write(json);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
