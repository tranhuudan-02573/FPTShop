package vn.edu.hcmuaf.fit.api.reviewers;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.json.JSONObject;
import vn.edu.hcmuaf.fit.until.HttpUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "ReviewerAPI", value = "/api/reviewer")
public class ReviewerAPI extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        String id = request.getParameter("id");
        Reviewer reviewers = ReviewerDAO.getInstance().get(" and id= " + id, Reviewer.class, null).get();
        JSONObject jsonObject = new JSONObject();
        jsonObject.put("reviewer", new JSONObject(reviewers));
        response.getWriter().write(jsonObject.toString());
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        Reviewer action = HttpUtil.of(request.getReader()).toModel(Reviewer.class);
        ReviewerDAO.getInstance().save(action);
        mapper.writeValue(response.getOutputStream(), action);
    }

    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");

        Reviewer action = HttpUtil.of(request.getReader()).toModel(Reviewer.class);
        ReviewerDAO.getInstance().update(action);
        mapper.writeValue(response.getOutputStream(), action);
    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");

        Reviewer action = HttpUtil.of(request.getReader()).toModel(Reviewer.class);
        ReviewerDAO.getInstance().delete(action);
        mapper.writeValue(response.getOutputStream(), action);
    }
}
