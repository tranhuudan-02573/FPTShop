package vn.edu.hcmuaf.fit.controller.admin;

import vn.edu.hcmuaf.fit.controller.api.orderDetail.OrderDetail;
import vn.edu.hcmuaf.fit.controller.api.orders.Order;
import vn.edu.hcmuaf.fit.controller.api.orders.OrderDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet(urlPatterns = {"/admin/home"})
public class Home extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        List<Order> orders = new OrderDAO().list(" and status = 'đã vận chuyển'", Order.class, null, null, null, null);
        Map<String, Integer> map = new HashMap<>();
        for (Order order : orders
        ) {
            List<OrderDetail> orderDetails = order._orderDetails();

            for (OrderDetail orderDetail : orderDetails
            ) {
                if (map.size() < 5)
                    map.put(orderDetail.getPhone().getName(), orderDetail._phone()._reviews().size());

            }

        }

        request.setAttribute("map", map);
        request.getRequestDispatcher("/views/admin/index.jsp").forward(request, response);
    }

    public static void main(String[] args) {
        List<Order> orders = new OrderDAO().list(" and status = 'đã vận chuyển'", Order.class, null, null, null, null);
        Map<String, Integer> map = new HashMap<>();
        for (Order order : orders
        ) {
            List<OrderDetail> orderDetails = order._orderDetails();

            for (OrderDetail orderDetail : orderDetails
            ) {
                if (map.size() < 5)
                    map.put(orderDetail.getPhone().getName(), orderDetail._phone()._reviews().size());

            }

        }
        System.out.println(map);
    }


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {


    }
}
