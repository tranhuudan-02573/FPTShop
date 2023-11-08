package vn.edu.hcmuaf.fit.controller.web.cart;

import vn.edu.hcmuaf.fit.config.logs.LogDAO;
import vn.edu.hcmuaf.fit.helper.Statics;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;


@WebServlet(name = "Carts", urlPatterns = {"/carts"})
public class CartsController extends HttpServlet {
        @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
            new LogDAO().saveLogInfo(request, "Vào trang Carts", CartsController.class);
            Statics.visits.putIfAbsent("Trang giỏ hàng", Statics.visits.getOrDefault("Trang giỏ hàng", 0) + 1);
            request.getRequestDispatcher("/views/web/cart.jsp").forward(request, response);
        }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
