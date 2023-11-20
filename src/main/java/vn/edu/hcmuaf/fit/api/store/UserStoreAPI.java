package vn.edu.hcmuaf.fit.api.store;

import com.fasterxml.jackson.databind.ObjectMapper;
import vn.edu.hcmuaf.fit.api.users.UserDAO;
import vn.edu.hcmuaf.fit.helper.FileManage;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.until.HttpUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(value = "/api/user-store")
public class UserStoreAPI extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }

    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");

        User user = HttpUtil.of(request.getReader()).toModel(User.class);
          UserDAO.getInstance().updateDelete(user);
        mapper.writeValue(response.getOutputStream(), "{}");

    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        User user = HttpUtil.of(request.getReader()).toModel(User.class);
          UserDAO.getInstance().delete(user);
        FileManage fileManage = new FileManage();
        fileManage.delete(user.getAvatar().split("/")[4],
                request.getServletContext().getRealPath("/assets/images/user")
        );
        mapper.writeValue(response.getOutputStream(), user);
    }
}
