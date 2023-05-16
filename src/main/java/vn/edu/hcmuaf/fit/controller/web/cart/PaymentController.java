package vn.edu.hcmuaf.fit.controller.web.cart;

import com.google.gson.Gson;
import com.google.gson.JsonObject;
import vn.edu.hcmuaf.fit.controller.api.orders.Order;
import vn.edu.hcmuaf.fit.controller.api.orders.OrderDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet(urlPatterns = {"/payment"})
public class PaymentController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }

    @Override
    protected void doPut(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setContentType("application/json");
        resp.setCharacterEncoding("UTF-8");
        Gson gson = new Gson();
        String json = req.getReader().readLine();
        JsonObject jsonObject = gson.fromJson(json, JsonObject.class);

        // Lấy giá trị thuộc tính "id"
        int id = jsonObject.get("orderId").getAsInt();

        Order order = new OrderDAO().get(" and id = " + id, Order.class, null).get();

        new OrderDAO().huy(order);


        PrintWriter out = resp.getWriter();
        out.print(jsonObject);
        out.flush();


    }
}
