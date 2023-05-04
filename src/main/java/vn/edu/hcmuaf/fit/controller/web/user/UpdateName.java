package vn.edu.hcmuaf.fit.controller.web.user;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;
import vn.edu.hcmuaf.fit.model.common.Response;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "UpdateName", value = "/user/UpdateName")
public class UpdateName extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }

    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User u = (User) SessionUntil.get(request, Variable.Global.USER.toString());
        ObjectMapper objectMapper = new ObjectMapper();
        JsonNode rootNode = objectMapper.readTree(request.getReader());
        String name = rootNode.get("name").asText();
        boolean gender = rootNode.get("gender").asBoolean();

        u.setName(name);
        u.setGender(gender);

        Response rs = new Response();

        if(new UserDAO().updateName(u)){


            rs.setStatus(1);
            rs.setMessage("Update name success");
            rs.setType("success");

        }else{
            rs.setStatus(0);
            rs.setMessage("Update name fail");
            rs.setType("error");
        }
        response.getWriter().write(objectMapper.writeValueAsString(rs));






    }
}
