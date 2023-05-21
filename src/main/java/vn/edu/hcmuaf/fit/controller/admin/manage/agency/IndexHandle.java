package vn.edu.hcmuaf.fit.controller.admin.manage.agency;

import vn.edu.hcmuaf.fit.controller.api.agency.Agency;
import vn.edu.hcmuaf.fit.controller.api.agency.AgencyDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/admin/manage/agency"})
public class IndexHandle extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Agency> users = new AgencyDAO().list("", Agency.class, null, null, null, null);
        request.setAttribute("agencys", users);

        request.getRequestDispatcher("/views/admin/manage/agency/index.jsp").forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
