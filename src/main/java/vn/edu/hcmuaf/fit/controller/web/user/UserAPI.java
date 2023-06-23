package vn.edu.hcmuaf.fit.controller.web.user;

import org.json.JSONObject;
import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet(name = "UserAPI", value = "/UserAPI")
public class UserAPI extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        response.setContentType("application/json");

        JSONObject jsonObject = new JSONObject();
        jsonObject.put("logined", SessionUntil.get(request, "USER") != null);
        PrintWriter out = response.getWriter();
        out.print(jsonObject);
        out.flush();


    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
