package vn.edu.hcmuaf.fit.controller.admin.manage.promot;

import vn.edu.hcmuaf.fit.controller.api.promots.PromotDAO;
import vn.edu.hcmuaf.fit.controller.api.promots.Promot;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/admin/manage/phone/promot"})
public class IndexHandle extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Promot> users = new PromotDAO().list("", Promot.class, null, null, null, null);
        request.setAttribute("promots", users);
        request.getRequestDispatcher("/views/admin/manage/promot/index.jsp").forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
