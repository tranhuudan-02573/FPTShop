package vn.edu.hcmuaf.fit.controller.api.phoneCap;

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

@WebServlet(value = "/api/phone-cap2")
public class PhoneCapAPI2 extends HttpServlet {


    @Override
    protected void doPut(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        resp.setContentType("application/json");

        String jsonRequestBody = req.getReader().readLine();
        JsonElement jsonElement = JsonParser.parseString(jsonRequestBody);
        JsonObject jsonObject = jsonElement.getAsJsonObject();
        int id = jsonObject.get("id").getAsInt();
        System.out.println(id);
        new PhoneCapDAO().stopSell(id);
        Gson gson = new Gson();
        resp.getWriter().write(gson.toJson("success"));


    }


}
