package vn.edu.hcmuaf.fit.controller.web.cart;

import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.controller.api.cartItems.Carts;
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
        if (carts.getAll(false).size() == 0) {
            SessionUntil.set(request, "type", "error");
            SessionUntil.set(request, "message", "bạn chưa có sản phẩm nào trong giỏ hàng");
            response.sendRedirect("/carts");
        } else {
            request.getRequestDispatcher("/views/web/checkout.jsp").forward(request, response);
        }

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

<<<<<<< Updated upstream
=======

        Order order = new Order();

        if (user != null) {
            order.setUserId(user.getId());

        } else {
            Customer customer = new Customer();
            customer.setEmail(cusEmail);
            customer.setAddress(cusAddress);
            customer.setPhone(cusPhone);
            customer.setName(cusName);
            int idcus = new CustomerDAO().save(customer);
            order.setCustomerId(idcus);
        }
        order.setTotal(carts.getAll(false).size());
//        order.setState("DANG XU LY");
        int id = new OrderDAO().save(order);
        List<CartItem> cartItemList = carts.getAll(false);

        for (CartItem item : cartItemList) {
            // save cart Items
            OrderDetail oderDetail = new OrderDetail();

            oderDetail.setQuantity(item.getQuantity());
            oderDetail.setPriceOr(item.totalSale());
//                oderDetail.setDiscount(null);
            oderDetail.setPhoneId(item.getPhoneId());
            oderDetail.setColorId(item.getColorId());
            oderDetail.setOrderId(id);

            new OrderDetailDAO().save(oderDetail);

            new CartItemDAO().delete(item);

        }

        MailReceipt.send(cusEmail, carts.getAll(false).size(), carts.totalSale(), cartItems);
        carts.getCartItems().clear();

        SessionUntil.set(request, Variable.Global.TYPE.toString(), "success");
        SessionUntil.set(request, Variable.Global.MESSAGE.toString(), "kiem tra mail cua ban");

        response.sendRedirect("/user-profile#panel22");
>>>>>>> Stashed changes
    }

}
