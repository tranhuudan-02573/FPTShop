package vn.edu.hcmuaf.fit.controller.api.users;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.json.JSONArray;
import org.json.JSONObject;
import vn.edu.hcmuaf.fit.controller.api.permissionAction.PermissionAction;
import vn.edu.hcmuaf.fit.until.HttpUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(urlPatterns = {"/api/user"})
public class UserAPI extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        String id = request.getParameter("id");

        User users = new UserDAO().get(" and id= " + id, User.class, null).get();
        JSONObject jsonObject = new JSONObject();
        jsonObject.put("user", new JSONObject(users));
        JSONArray jsonArray = new JSONArray();
        for (PermissionAction per : users._actions()
        ) {

            JSONObject jsonObject1 = new JSONObject();
            jsonObject1.put("permission", new JSONObject(per));
            jsonObject1.put("action", new JSONObject(per._action()));
            jsonArray.put(jsonObject1);

        }
        jsonObject.put("permission_action", jsonArray);
        response.getWriter().write(jsonObject.toString());
    }


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        User user = HttpUtil.of(request.getReader()).toModel(User.class);
        new UserDAO().save(user);
        mapper.writeValue(response.getOutputStream(), user);
    }

    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        User user = HttpUtil.of(request.getReader()).toModel(User.class);
        new UserDAO().update(user);
        mapper.writeValue(response.getOutputStream(), user);
    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        User user = HttpUtil.of(request.getReader()).toModel(User.class);
        new UserDAO().deleteSoftUser(user);

        mapper.writeValue(response.getOutputStream(), user);

    }
}
