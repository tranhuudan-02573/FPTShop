package vn.edu.hcmuaf.fit.controller.web.cart;

import vn.edu.hcmuaf.fit.controller.api.confirmationtoken.ConfirmationToken2;
import vn.edu.hcmuaf.fit.controller.api.confirmationtoken.ConfirmationTokenDAO2;
import vn.edu.hcmuaf.fit.controller.api.orders.OrderDAO;
import vn.edu.hcmuaf.fit.helper.MailReceipt;
import vn.edu.hcmuaf.fit.until.SessionUntil;
import vn.edu.hcmuaf.fit.until.TranportUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(urlPatterns = {"/accept-order"})
public class AcceptOrderController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String token = request.getParameter("token");
        String action = request.getParameter("action");


        ConfirmationToken2 confirmationToken = new ConfirmationTokenDAO2().get(" and token = '" + token + "'", ConfirmationToken2.class, null).orElse(null);
        if (confirmationToken != null) {
            if (confirmationToken.getConfirmed_at() != null) {
                SessionUntil.set(request, "type", "error");
                SessionUntil.set(request, "message", "token đã được sử dụng vui lòng đăng nhập lại");
            } else {

                if (action.equals("accept")) {
                    Integer idtran = TranportUntil.registerTran(confirmationToken._order()._agency().getDistrictID(), confirmationToken._order()._agency().getWardCode(), confirmationToken._order().getDistrictID(), confirmationToken._order().getWardCode(),
                            confirmationToken._order().getHeight(), confirmationToken._order().getLength(), confirmationToken._order().getWidth(), confirmationToken._order().getWeight()
                    );
                    confirmationToken._order().setTranportId(idtran);
                    new OrderDAO().updateAccept(confirmationToken._order());
                    SessionUntil.set(request, "type", "success");
                    SessionUntil.set(request, "message", "Đã xác nhận đơn hàng");
                    MailReceipt.send2(request, confirmationToken._order().getEmail(), "Đã xác nhận thành công");
                } else if (action.equals("cancel")) {
                    new OrderDAO().huyXacNhan(confirmationToken._order());
                    SessionUntil.set(request, "type", "error");
                    SessionUntil.set(request, "message", "Đã hủy đơn hàng");
                    MailReceipt.send2(request, confirmationToken._order().getEmail(), "Đã hủy thành công");
                }

                new ConfirmationTokenDAO2().active(token, action);
            }
        }
        response.sendRedirect("/user-profile");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws
            ServletException, IOException {

    }
}
