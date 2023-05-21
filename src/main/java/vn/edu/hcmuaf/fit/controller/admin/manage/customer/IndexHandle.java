package vn.edu.hcmuaf.fit.controller.admin.manage.customer;

import vn.edu.hcmuaf.fit.controller.api.customer.Customer;
import vn.edu.hcmuaf.fit.controller.api.customer.CustomerDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/manage/people/customer")
public class IndexHandle extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        List<Customer> reviewers = new CustomerDAO().list("", Customer.class, null, null, null, null);
        request.setAttribute("customers", reviewers);
        request.getRequestDispatcher("/views/admin/manage/customer/index.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
