package vn.edu.hcmuaf.fit.controller.api.log;

import com.google.gson.Gson;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import vn.edu.hcmuaf.fit.common.LogDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(urlPatterns = {"/api/log"})
public class LogAPI extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }

    @Override
    protected void doDelete(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("application/json");

        String jsonRequestBody = req.getReader().readLine();
        JsonElement jsonElement = JsonParser.parseString(jsonRequestBody);
        JsonObject jsonObject = jsonElement.getAsJsonObject();

        if (jsonObject.has("id")) {
            int id = jsonObject.get("id").getAsInt();
            if (jsonObject.has("type")) {
                int type = jsonObject.get("type").getAsInt();
                if (type == 1) {
                    new LogDAO().deleteLog1(id);
                } else if (type == 2) {
                    new LogDAO().deleteLog2(id);
                }
            } else {


                new LogDAO().deleteLog(id);
            }
        } else {
            if (jsonObject.has("type")) {
                int type = jsonObject.get("type").getAsInt();
                if (type == 1) {
                    new LogDAO().deleteAll1();
                } else if (type == 2) {
                    new LogDAO().deleteAll2();
                }
            } else
                new LogDAO().deleteAll();
        }

        Gson gson = new Gson();
        resp.getWriter().write(gson.toJson("success"));
    }
}
