package vn.edu.hcmuaf.fit.controller.web.cart;

import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.common.Transport;
import vn.edu.hcmuaf.fit.controller.api.confirmationtoken.ConfirmationToken;
import vn.edu.hcmuaf.fit.controller.api.confirmationtoken.ConfirmationTokenDAO;
import vn.edu.hcmuaf.fit.controller.api.orders.Order;
import vn.edu.hcmuaf.fit.controller.api.orders.OrderDAO;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.helper.MailReceipt;
import vn.edu.hcmuaf.fit.until.SessionUntil;
import vn.edu.hcmuaf.fit.until.TranportUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Timestamp;

@WebServlet(urlPatterns = {"/accept-order"})
public class AcceptOrderController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String token = request.getParameter("token");
        String action = request.getParameter("action");


        ConfirmationToken confirmationToken = new ConfirmationTokenDAO().get(" and token = '" + token + "'", ConfirmationToken.class, null).orElse(null);
        if (confirmationToken != null) {
            if (confirmationToken.getConfirmed_at() != null) {
                SessionUntil.set(request, "type", "error");
                SessionUntil.set(request, "message", "token đã được sử dụng vui lòng đăng nhập lại");
            } else {
                if (action.equals("accept")) {
                    Transport idtran = TranportUntil.registerTran(confirmationToken._order()._agency().getDistrictID(), confirmationToken._order()._agency().getWardCode(), confirmationToken._order().getDistrictID(), confirmationToken._order().getWardCode(),
                            confirmationToken._order().getHeight(), confirmationToken._order().getLength(), confirmationToken._order().getWidth(), confirmationToken._order().getWeight()
                    );

                    Order o = confirmationToken._order();
                    o.setTranportId(idtran != null ? idtran.getId() : "0");
                    o.setStatus("đang vận chuyển");
                    new OrderDAO().updateAccept(o);
                    SessionUntil.set(request, "type", "success");
                    SessionUntil.set(request, "message", "Đã xác nhận đơn hàng");
                    MailReceipt.send2(request, confirmationToken._order().getEmail(), "Đã xác nhận thành công ngày giao đến " + (idtran != null ? idtran.getLeadTime() : o.getTimeTran() + ""));
                    new LogDAO().saveLogInfo(request, "Đã xác nhận đơn hàng", AcceptOrderController.class);
                } else if (action.equals("cancel")) {
                    new OrderDAO().huyXacNhan(confirmationToken._order());
                    SessionUntil.set(request, "type", "error");
                    SessionUntil.set(request, "message", "Đã hủy đơn hàng");
                    MailReceipt.send2(request, confirmationToken._order().getEmail(), "Đã hủy thành công vào ngày " + new Timestamp(System.currentTimeMillis()));
                    new LogDAO().saveLogInfo(request, "Đã hủy thành công", AcceptOrderController.class);
                }

                new ConfirmationTokenDAO().active2(token, action);
            }
        }
        User user = (User) SessionUntil.get(request, "USER");
        if (user != null) {
            response.sendRedirect("/user-profile");
        } else {
            response.sendRedirect("/home");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws
            ServletException, IOException {

    }
}
