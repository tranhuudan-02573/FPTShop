package vn.edu.hcmuaf.fit.controller.admin;

import vn.edu.hcmuaf.fit.controller.api.agency.Agency;
import vn.edu.hcmuaf.fit.controller.api.agency.AgencyDAO;
import vn.edu.hcmuaf.fit.controller.api.cartItems.CartItem;
import vn.edu.hcmuaf.fit.controller.api.cartItems.CartItemDAO;
import vn.edu.hcmuaf.fit.controller.api.colors.Color;
import vn.edu.hcmuaf.fit.controller.api.colors.ColorDAO;
import vn.edu.hcmuaf.fit.controller.api.customer.Customer;
import vn.edu.hcmuaf.fit.controller.api.customer.CustomerDAO;
import vn.edu.hcmuaf.fit.controller.api.endows.Endow;
import vn.edu.hcmuaf.fit.controller.api.endows.EndowDAO;
import vn.edu.hcmuaf.fit.controller.api.orderDetail.OrderDetail;
import vn.edu.hcmuaf.fit.controller.api.orderDetail.OrderDetailDAO;
import vn.edu.hcmuaf.fit.controller.api.orders.Order;
import vn.edu.hcmuaf.fit.controller.api.orders.OrderDAO;
import vn.edu.hcmuaf.fit.controller.api.phones.Phone;
import vn.edu.hcmuaf.fit.controller.api.phones.PhoneDAO;
import vn.edu.hcmuaf.fit.controller.api.promots.Promot;
import vn.edu.hcmuaf.fit.controller.api.promots.PromotDAO;
import vn.edu.hcmuaf.fit.controller.api.sales.Sale;
import vn.edu.hcmuaf.fit.controller.api.sales.SaleDAO;
import vn.edu.hcmuaf.fit.controller.api.socialAccount.SocialAccount;
import vn.edu.hcmuaf.fit.controller.api.socialAccount.SocialAccountDAO;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;
import vn.edu.hcmuaf.fit.controller.api.vendor.VendorDAO;
import vn.edu.hcmuaf.fit.controller.api.vendor.Vendor;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet(urlPatterns = {"/admin/home"})
public class Home extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        List<Order> orders = new OrderDAO().list(" and status = 'đã vận chuyển' ", Order.class, null, null, null, null);
        Map<String, Integer> map = new HashMap<>();
        Map<String, List<String>> map2 = new HashMap<>();
        Map<String, Integer> map3 = new HashMap<>();
        Map<String, Integer> map4 = new HashMap<>();
        int numberOrder = new OrderDAO().list("", Order.class, null, null, null, null).size();
        int numberUser = new UserDAO().list("", User.class, null, null, null, null).size();
        int numberAgency = new AgencyDAO().list("", Agency.class, null, null, null, null).size();
        int numberCustomer = new CustomerDAO().list("", Customer.class, null, null, null, null).size();
        int numberSale = new SaleDAO().list("", Sale.class, null, null, null, null).size();
        int numberVendor = new VendorDAO().list("", Vendor.class, null, null, null, null).size();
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

        List<CartItem> cartItems = new CartItemDAO().list("  GROUP BY phoneId, colorId, capId ORDER BY sum(quantity) desc limit 5", CartItem.class, null, null, null, null);


        Map<CartItem, Integer> map5 = new HashMap<>();

        for (CartItem cc : cartItems
        ) {
            map5.put(cc, Integer.parseInt(new CartItemDAO().getCustom("sum(quantity) as sl", " and colorId =" + cc.getColorId() + " and capId =" + cc.getCapId() + " and phoneId = " + cc.getPhoneId() + " GROUP BY phoneId, colorId, capId")));
        }

        request.setAttribute("cartItems", map5);

        List<String> colorId = new OrderDAO().listCustom2(" order_detail.colorId ", " and orders.status = 'đã vận chuyển' group by order_detail.colorId limit 5 ", " left join order_detail on order_detail.orderId = orders.id ");

        for (String sttt : colorId) {
            map3.put(new ColorDAO().get(" and id=" + sttt, Color.class, null).get().getName(), Integer.parseInt(new OrderDetailDAO().getCustom2("sum(order_detail.quantity)", " and orders.status = 'đã vận chuyển' and order_detail.colorId=" + sttt + " group by order_detail.colorId", " left join orders on orders.id = order_detail.orderId ")));
        }
        List<String> brand = new OrderDAO().listCustom2(" order_detail.phoneId ", " and orders.status = 'đã vận chuyển' group by order_detail.phoneId limit 5 ", " left join order_detail on order_detail.orderId = orders.id ");

        for (String sttt : brand) {
            map4.put(new PhoneDAO().get(" and id=" + sttt, Phone.class, null).get()._brand().getName(), Integer.parseInt(new OrderDetailDAO().getCustom2("count(order_detail.phoneId)", " and orders.status = 'đã vận chuyển' and order_detail.phoneId=" + sttt + " group by order_detail.phoneId", " left join orders on orders.id = order_detail.orderId ")));
        }

        Integer google = new SocialAccountDAO().list(" and provider ='GOOGLE'", SocialAccount.class, null, null, null, null).size();
        Integer facebook = new SocialAccountDAO().list(" and provider ='FACEBOOK'", SocialAccount.class, null, null, null, null).size();
        Integer pass = new UserDAO().list(" and (isDelete is false or isDelete is null) and method_pass is true", User.class, null, null, null, null).size();
        List<String> month = new OrderDAO().listCustom(" MONTH(updated_at) ", "and status = 'đã vận chuyển' and updated_at >=DATE_SUB(CURRENT_TIMESTAMP(),INTERVAL 9 MONTH) group by MONTH(updated_at) order by MONTH(updated_at)");

        for (String st : month) {
            List<String> list = new ArrayList<>();
            list.add(new OrderDAO().getCustom(" count(id) ", " and MONTH(updated_at) =" + st + " and status = 'đã vận chuyển' and updated_at >=DATE_SUB(CURRENT_TIMESTAMP(),INTERVAL 9 MONTH) group by MONTH(updated_at) order by MONTH(updated_at)"));
            list.add(new OrderDAO().getCustom(" sum(totalMount) ", " and MONTH(updated_at) =" + st + " and status = 'đã vận chuyển' and updated_at >=DATE_SUB(CURRENT_TIMESTAMP(),INTERVAL 9 MONTH) group by MONTH(updated_at) order by MONTH(updated_at)"));
            map2.put(st, list);
        }


        request.setAttribute("google", google);
        request.setAttribute("facebook", facebook);
        request.setAttribute("pass", pass);
        request.setAttribute("map", map);
        request.setAttribute("map4", map4);
        request.setAttribute("map3", map3);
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
