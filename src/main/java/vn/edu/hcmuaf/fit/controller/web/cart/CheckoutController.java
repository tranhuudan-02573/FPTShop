package vn.edu.hcmuaf.fit.controller.web.cart;

import vn.edu.hcmuaf.fit.api.cer.CerDAO;
import vn.edu.hcmuaf.fit.api.cer.Certificate;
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
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Optional;

@WebServlet(name = "checkout", urlPatterns = {"/checkout"})
public class CheckoutController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Carts carts = (Carts) SessionUntil.get(request, Variable.Global.CART.toString());
        User acc = (User) SessionUntil.get(request, "USER");

        if (acc == null) {
            SessionUntil.set(request, "type", "error");
            SessionUntil.set(request, "message", "bạn cần đăng nhập để đặt hàng");
            response.sendRedirect("/home#show");
        } else {

            Optional<Certificate> cer = CerDAO.getInstance().getCer(" and userId = " + acc.getId() + " and status = 'SELECTED'");
            if (cer.isPresent()) {
                if (new Timestamp(System.currentTimeMillis()).after(cer.get().getEndDate())) {
                    SessionUntil.set(request, "type", "error3");
                    SessionUntil.set(request, "message", "chứng thư đã hết hạn");
                    response.sendRedirect("/user-profile#panel25#show5");
                } else {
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
            } else {
                SessionUntil.set(request, "type", "error");
                SessionUntil.set(request, "message", "bạn cần tạo chứng chỉ để đặt hàng");
                List<String> err = new ArrayList<>();
                err.add(" tạo chứng thư trước khi đặt hàng");
                SessionUntil.set(request, "errors3", err);
                response.sendRedirect("/user-profile#panel25#show5");
            }
        }

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }

}
