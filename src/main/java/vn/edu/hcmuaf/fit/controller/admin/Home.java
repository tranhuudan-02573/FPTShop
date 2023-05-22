package vn.edu.hcmuaf.fit.controller.admin;

import vn.edu.hcmuaf.fit.controller.api.agency.Agency;
import vn.edu.hcmuaf.fit.controller.api.agency.AgencyDAO;
import vn.edu.hcmuaf.fit.controller.api.customer.Customer;
import vn.edu.hcmuaf.fit.controller.api.customer.CustomerDAO;
import vn.edu.hcmuaf.fit.controller.api.endows.Endow;
import vn.edu.hcmuaf.fit.controller.api.endows.EndowDAO;
import vn.edu.hcmuaf.fit.controller.api.orderDetail.OrderDetail;
import vn.edu.hcmuaf.fit.controller.api.orderDetail.OrderDetailDAO;
import vn.edu.hcmuaf.fit.controller.api.orders.Order;
import vn.edu.hcmuaf.fit.controller.api.orders.OrderDAO;
import vn.edu.hcmuaf.fit.controller.api.promots.Promot;
import vn.edu.hcmuaf.fit.controller.api.promots.PromotDAO;
import vn.edu.hcmuaf.fit.controller.api.sales.Sale;
import vn.edu.hcmuaf.fit.controller.api.sales.SaleDAO;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;
import vn.edu.hcmuaf.fit.controller.etc.impl.VendorDAO;
import vn.edu.hcmuaf.fit.model.Vendor;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet(urlPatterns = {"/admin/home"})
public class Home extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        List<Order> orders = new OrderDAO().list(" and status = 'đã vận chuyển'     ", Order.class, null, null, null, null);
        Map<String, Integer> map = new HashMap<>();
        Map<String, List<String>> map2 = new HashMap<>();
        int numberOrder = new OrderDAO().list("", Order.class, null,    null, null, null).size();
        int numberUser = new UserDAO().list("", User.class, null, null, null, null).size();
        int numberAgency = new AgencyDAO().list("", Agency.class, null, null, null, null).size();
        int numberCustomer = new CustomerDAO().list("", Customer.class, null, null, null, null).size();
        int numberSale = new SaleDAO().list("", Sale.class, null, null, null, null).size();
        int numberVendor = new VendorDAO().list("", Vendor.class , null, null, null, null).size();
        int numberPromote = new PromotDAO().list("", Promot.class, null, null, null, null).size();
        int numberEndow = new EndowDAO().list("", Endow.class, null, null, null, null).size();
        for (Order order : orders
        ) {
            List<OrderDetail> orderDetails = order._orderDetails();

            for (OrderDetail orderDetail : orderDetails
            ) {
                if (map.size() < 5)
                    map.put(orderDetail.getPhone().getName(), orderDetail._phone()._reviews().size());
            }

        }

        List<String> month = new OrderDAO().listCustom(" MONTH(updated_at) ", "and status = 'đã vận chuyển' and updated_at >=DATE_SUB(CURRENT_TIMESTAMP(),INTERVAL 9 MONTH) group by MONTH(updated_at) order by MONTH(updated_at)");

        for (String st : month) {
            List<String> list = new ArrayList<>();
            list.add(new OrderDAO().getCustom(" count(id) ", " and MONTH(updated_at) =" + st + " and status = 'đã vận chuyển' and updated_at >=DATE_SUB(CURRENT_TIMESTAMP(),INTERVAL 9 MONTH) group by MONTH(updated_at) order by MONTH(updated_at)"));
            list.add(new OrderDAO().getCustom(" sum(totalMount) ", " and MONTH(updated_at) =" + st + " and status = 'đã vận chuyển' and updated_at >=DATE_SUB(CURRENT_TIMESTAMP(),INTERVAL 9 MONTH) group by MONTH(updated_at) order by MONTH(updated_at)"));
            map2.put(st, list);
        }

        request.setAttribute("map", map);
        request.setAttribute("map2", map2);
        request.setAttribute("numberOrder", numberOrder);
        request.setAttribute("numberUser", numberUser);
        request.setAttribute("numberAgency", numberAgency);
        request.setAttribute("numberCustomer", numberCustomer);
        request.setAttribute("numberSale", numberSale);
        request.setAttribute("numberVendor", numberVendor);
        request.setAttribute("numberPromote", numberPromote);
        request.setAttribute("numberEndow", numberEndow);
        request.getRequestDispatcher("/views/admin/index.jsp").forward(request, response);
    }


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {


    }
}
