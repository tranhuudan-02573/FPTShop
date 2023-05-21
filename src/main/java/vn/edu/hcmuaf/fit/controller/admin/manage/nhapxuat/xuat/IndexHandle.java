package vn.edu.hcmuaf.fit.controller.admin.manage.nhapxuat.xuat;

import vn.edu.hcmuaf.fit.controller.api.nhapxuat.ExportInvoice;
import vn.edu.hcmuaf.fit.controller.api.nhapxuat.ExportInvoiceDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/admin/manage/agency/export"})
public class IndexHandle extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<ExportInvoice> users = new ExportInvoiceDAO().list("", ExportInvoice.class, null, null, null, null);
        request.setAttribute("exports", users);
        request.getRequestDispatcher("/views/admin/manage/export/index.jsp").forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
