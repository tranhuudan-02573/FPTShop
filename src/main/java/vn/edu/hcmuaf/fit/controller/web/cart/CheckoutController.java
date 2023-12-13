package vn.edu.hcmuaf.fit.controller.web.cart;

import vn.edu.hcmuaf.fit.api.cer.CerDAO;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.config.logs.LogDAO;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.api.cartItems.Carts;
import vn.edu.hcmuaf.fit.helper.Statics;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "checkout", urlPatterns = {"/checkout"})
public class CheckoutController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Carts carts = (Carts) SessionUntil.get(request, Variable.Global.CART.toString());
        User acc = (User) SessionUntil.get(request, "USER");
        if (CerDAO.getInstance().getCertificateByStatus(acc.getId(), vn.edu.hcmuaf.fit.constant.Certificate.SELECTED.getQuery()).isEmpty()) {
            System.out.println("RUN CHECKKKKKKKKKKKKKKKKKKKKK");
            request.setAttribute("showNoCertificateModal", true);
            request.getRequestDispatcher("/views/web/cart.jsp").forward(request, response);
            return;
        }

        if (carts.getAll(false).size() == 0) {
            SessionUntil.set(request, "type", "error");
            SessionUntil.set(request, "message", "bạn chưa có sản phẩm nào trong giỏ hàng");
            LogDAO.getInstance()
                    .saveLogInfo(request, "không có sản phẩm khi Vào trang carts", CheckoutController.class);

            response.sendRedirect("/carts");

        } else {
            LogDAO.getInstance()
                    .saveLogInfo(request, " Vào trang carts", CheckoutController.class);
            Statics.visits.putIfAbsent("Trang đặt hàng", Statics.visits.getOrDefault("Trang đặt hàng", 0) + 1);
            request.getRequestDispatcher("/views/web/checkout.jsp").forward(request, response);
        }

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }

}
