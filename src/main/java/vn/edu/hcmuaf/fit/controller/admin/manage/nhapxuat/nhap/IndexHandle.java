package vn.edu.hcmuaf.fit.controller.admin.manage.nhapxuat.nhap;

import vn.edu.hcmuaf.fit.controller.api.nhapxuat.ImportInvoice;
import vn.edu.hcmuaf.fit.controller.api.nhapxuat.ImportInvoiceDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/admin/manage/agency/import"})
public class IndexHandle extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<ImportInvoice> users = new ImportInvoiceDAO().list("", ImportInvoice.class, null, null, null, null);
        request.setAttribute("imports", users);
        request.getRequestDispatcher("/views/admin/manage/import/index.jsp").forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
