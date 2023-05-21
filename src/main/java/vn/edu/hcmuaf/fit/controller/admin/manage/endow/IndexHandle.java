package vn.edu.hcmuaf.fit.controller.admin.manage.endow;

import vn.edu.hcmuaf.fit.controller.api.endows.Endow;
import vn.edu.hcmuaf.fit.controller.api.endows.EndowDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/admin/manage/phone/endow"})
public class IndexHandle extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Endow> users = new EndowDAO().list("", Endow.class, null, null, null, null);
        request.setAttribute("endows", users);
        request.getRequestDispatcher("/views/admin/manage/endow/index.jsp").forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
