package vn.edu.hcmuaf.fit.api.reviews;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.google.gson.Gson;
import vn.edu.hcmuaf.fit.api.reviewers.Reviewer;
import vn.edu.hcmuaf.fit.api.reviewers.ReviewerDAO;
import vn.edu.hcmuaf.fit.commnon.Pagination;
import vn.edu.hcmuaf.fit.until.HttpUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@WebServlet(value = "/api/review")
public class ReviewAPI extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String page = request.getParameter("page");
        String phoneId = request.getParameter("phoneId");

        Pagination<ReviewView> pagination = new Pagination<>();
        pagination.setCurrentPage(Integer.parseInt(page));
        pagination.setPageSize(3);
        double total = Double.parseDouble(new ReviewDAO().getCustom(" count(id) ", "    and phoneId=" + phoneId)) / pagination.getPageSize();

        if (Math.floor(total) != Math.ceil(total))
            total = Math.ceil(total);
        pagination.setTotalPage((int) total);

        new ReviewDAO().list0(" and phoneId =" + phoneId, Review.class, null, null, null, "created_at desc", pagination.getPageSize(), (Integer.parseInt(page) - 1) * pagination.getPageSize()).forEach(review -> {
            pagination.getData().add(review.toReviewView(Integer.parseInt(phoneId)));
        });

        String json = new Gson().toJson(pagination);
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write(json);

    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        Review promot = HttpUtil.of(request.getReader()).toModel(Review.class);
        new ReviewDAO().delete(promot);
        mapper.writeValue(response.getOutputStream(), promot);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("application/json");
        JsonNode rootNode = mapper.readTree(req.getReader());
        Review review = new Review();
        int userId = rootNode.get("userId").asInt();
        int phoneId = rootNode.get("phoneId").asInt();
        String content = rootNode.get("content").asText();
        int star = rootNode.get("star").asInt();
        review.setContent(content);
        review.setPhoneId(phoneId);
        review.setStar(star);
        review.setUserId(userId);
        if (userId == 0) {

            String name = rootNode.get("name").asText();
            String phone = rootNode.get("phone").asText();
            String email = rootNode.get("email").asText();
            Reviewer reviewer = new Reviewer();
            reviewer.setName(name);
            reviewer.setPhone(phone);
            reviewer.setEmail(email);
            int id = new ReviewerDAO().save(reviewer);
            review.setReviewerId(id);
            review.setUserId(null);
        }
        new ReviewDAO().save(review);
        Map<String, Integer> resultMap = new HashMap<>();
        resultMap.put("star", star);
        mapper.writeValue(resp.getOutputStream(), resultMap);
    }
}
