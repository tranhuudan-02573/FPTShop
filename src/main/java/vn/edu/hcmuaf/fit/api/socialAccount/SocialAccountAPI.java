package vn.edu.hcmuaf.fit.api.socialAccount;

import com.fasterxml.jackson.databind.ObjectMapper;
import vn.edu.hcmuaf.fit.until.HttpUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "SocialAccountAPI", value = "/api/social-acount")
public class SocialAccountAPI extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        SocialAccount action = HttpUtil.of(request.getReader()).toModel(SocialAccount.class);
          SocialAccountDAO.getInstance().save(action);
        mapper.writeValue(response.getOutputStream(), action);
    }

    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");

        SocialAccount action = HttpUtil.of(request.getReader()).toModel(SocialAccount.class);
        SocialAccountDAO.getInstance().update(action);
        mapper.writeValue(response.getOutputStream(), action);
    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");

        SocialAccount action = HttpUtil.of(request.getReader()).toModel(SocialAccount.class);
        SocialAccountDAO.getInstance().delete(action);
        mapper.writeValue(response.getOutputStream(), action);
    }
}
