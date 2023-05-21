package vn.edu.hcmuaf.fit.controller.api.users;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.json.JSONObject;
import vn.edu.hcmuaf.fit.until.HttpUtil;
import vn.edu.hcmuaf.fit.until.TranportUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.net.URISyntaxException;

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
//        JSONArray jsonArray = new JSONArray();
//        for (PermissionAction per : users._actions()
//        ) {
//
//            JSONObject jsonObject1 = new JSONObject();
//            jsonObject1.put("permission", new JSONObject(per));
//            jsonObject1.put("action", new JSONObject(per._action()));
//            jsonArray.put(jsonObject1);
//
//        }
//        jsonObject.put("permission_action", jsonArray);

        if (users._socialAccount() != null) {
            jsonObject.put("social_account", new JSONObject(users._socialAccount()));
        }
        try {
            jsonObject.put("tinh", TranportUntil.getNameTinh(request, users.getProvinceID()));
            jsonObject.put("xa", TranportUntil.getNameHuyen(request, users.getProvinceID(), users.getDistrictID()));
            jsonObject.put("huyen", TranportUntil.getNameXa(request, users.getProvinceID(), users.getDistrictID(), users.getWardCode()));
        } catch (URISyntaxException e) {
            throw new RuntimeException(e);
        }

        response.getWriter().write(jsonObject.toString());
    }


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = new User();
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String gender = request.getParameter("gender");
        String birthD = request.getParameter("birthD");
        String active = request.getParameter("active");
        String enable = request.getParameter("enable");

        user.setPermission("USER");

        new UserDAO().save(user);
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
