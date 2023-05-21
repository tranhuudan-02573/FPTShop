package vn.edu.hcmuaf.fit.controller.admin.manage.sale;

import vn.edu.hcmuaf.fit.controller.api.sales.SaleDAO;
import vn.edu.hcmuaf.fit.controller.api.sales.Sale;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(urlPatterns = {"/admin/manage/phone/sale/edit"})
public class EditHandle extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        int ids = 0;
        if (id != null) {
            ids = Integer.parseInt(id.trim());
            if (ids != 0) {
                Sale u = new SaleDAO().get(" and id = " + ids, Sale.class, null).get();
                request.setAttribute("sale", u);
            }
        }

        request.getRequestDispatcher("/views/admin/manage/sale/edit.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
