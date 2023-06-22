package vn.edu.hcmuaf.fit.controller.web.vnpay;

import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.controller.api.orders.Order;
import vn.edu.hcmuaf.fit.controller.api.orders.OrderDAO;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(urlPatterns = {"/pay/vnpay_index"})
public class VnpayController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        Integer id = (Integer) request.getAttribute("id");
        Order order = new OrderDAO().get(" and id = " + id, Order.class, null).get();
        if (id != null) {

            request.setAttribute("total", order.getTotal());
            request.setAttribute("mount", order.getTotalMount());

        } else {
            SessionUntil.set(request, "type", "error");
            User user = (User) SessionUntil.get(request, "user");


            new LogDAO().saveLogALERT(request, "Lỗi thanh toán ở người dùng"+ user, VnpayController.class);
            SessionUntil.set(request, "message", "lỗi thanh toán");

            response.sendRedirect("/home");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
