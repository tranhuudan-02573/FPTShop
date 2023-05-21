package vn.edu.hcmuaf.fit.controller.admin.manage.reviewer;

import vn.edu.hcmuaf.fit.controller.api.reviewers.Reviewer;
import vn.edu.hcmuaf.fit.controller.api.reviewers.ReviewerDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/manage/people/reviewer")
public class IndexHandle extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        List<Reviewer> reviewers = new ReviewerDAO().list("", Reviewer.class, null, null, null, null);
        request.setAttribute("reviewers", reviewers);


        request.getRequestDispatcher("/views/admin/manage/reviewer/index.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
