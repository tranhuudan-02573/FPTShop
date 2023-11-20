package vn.edu.hcmuaf.fit.api.historyLogin;

import com.google.gson.Gson;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(urlPatterns = {"/api/history-login"})
public class HistoryAPI extends HttpServlet {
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
              HistoryDAO.getInstance().delete(id);
        } else   HistoryDAO.getInstance().deleteAll();
        Gson gson = new Gson();
        resp.getWriter().write(gson.toJson("success"));

    }
}
