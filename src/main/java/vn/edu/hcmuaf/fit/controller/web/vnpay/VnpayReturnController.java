package vn.edu.hcmuaf.fit.controller.web.vnpay;


import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.common.Transport;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.controller.api.cartItems.Carts;
import vn.edu.hcmuaf.fit.controller.api.orders.Order;
import vn.edu.hcmuaf.fit.controller.api.orders.OrderDAO;
import vn.edu.hcmuaf.fit.controller.api.pay.Pay;
import vn.edu.hcmuaf.fit.controller.api.pay.PayDAO;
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
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.sql.Timestamp;
import java.text.SimpleDateFormat;
import java.util.*;

@WebServlet(urlPatterns = {"/pay/vnpay_return"})
public class VnpayReturnController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Carts carts = (Carts) SessionUntil.get(request, Variable.Global.CART.toString());

        Map fields = new HashMap();
        for (Enumeration params = request.getParameterNames(); params.hasMoreElements(); ) {
            String fieldName = URLEncoder.encode((String) params.nextElement(), StandardCharsets.US_ASCII.toString());
            String fieldValue = URLEncoder.encode(request.getParameter(fieldName), StandardCharsets.US_ASCII.toString());
            if ((fieldValue != null) && (fieldValue.length() > 0)) {
                fields.put(fieldName, fieldValue);
            }
        }

        String vnp_SecureHash = request.getParameter("vnp_SecureHash");
        if (fields.containsKey("vnp_SecureHashType")) {
            fields.remove("vnp_SecureHashType");
        }
        if (fields.containsKey("vnp_SecureHash")) {
            fields.remove("vnp_SecureHash");
        }
        String signValue = Config.hashAllFields(fields);
        List<String> errors = new ArrayList<>();
        String vnp_TxnRef = request.getParameter("vnp_TxnRef");
        String vnp_Amount = request.getParameter("vnp_Amount");
        String vnp_OrderInfo = request.getParameter("vnp_OrderInfo");
        String vnp_TransactionNo = request.getParameter("vnp_TransactionNo");
        String vnp_BankTranNo = request.getParameter("vnp_BankTranNo");
        String vnp_BankCode = request.getParameter("vnp_BankCode");
        String vnp_PayDate = request.getParameter("vnp_PayDate");
        String vnp_TmnCode = request.getParameter("vnp_TmnCode");
        String vnp_TransactionStatus = request.getParameter("vnp_TransactionStatus");
        Order oder = new OrderDAO().get(" and id = " + vnp_TxnRef, Order.class, null).get();
        if (signValue.equals(vnp_SecureHash)) {
            Pay pay = new Pay();
            boolean check = false;

            pay.setVnp_PayDate(convertStringToTimestamp(vnp_PayDate));
            pay.setVnp_TxnRef(Integer.parseInt(vnp_TxnRef));
            pay.setVnp_Amount(Integer.parseInt(vnp_Amount));
            pay.setVnp_OrderInfo(vnp_OrderInfo);
            pay.setVnp_TransactionNo(vnp_TransactionNo);
            pay.setVnp_BankTranNo(vnp_BankTranNo);
            pay.setVnp_TransactionStatus(Integer.parseInt(vnp_TransactionStatus));
            pay.setVnp_BankCode(vnp_BankCode);
            pay.setVnp_TmnCode(vnp_TmnCode);

            if ("00".equals(vnp_TransactionStatus)) {
                check = true;
                pay.setStatus("đã thanh toán thành công");
                new LogDAO().saveLogInfo(request, "Thanh toán đơn hàng " + oder.getId() + " thành công", VnpayReturnController.class);
                Transport idtran = TranportUntil.registerTran(oder._agency().getDistrictID(), oder._agency().getWardCode(), oder.getDistrictID(), oder.getWardCode(),
                        oder.getHeight(), oder.getLength(), oder.getWidth(), oder.getWeight()
                );
                oder.setTranportId(idtran != null ? idtran.getId() : "0");
                oder.setStatus("đang vận chuyển" );
                new OrderDAO().updateAccept(oder);

            } else {
                check = false;
                new LogDAO().saveLogInfo(request, "Thanh toán đơn hàng " + oder.getId() + " thất bại", VnpayReturnController.class);
                pay.setStatus("đã thanh toán thất bại");
            }

            new PayDAO().save(pay);
            if (check) {
                MailReceipt.send3(oder.getEmail(), oder.getId());

                SessionUntil.set(request, "message", "Thanh toán thành công vui lòng kiểm tra email để xem thông tin đơn hàng");
                SessionUntil.set(request, "type", "success");
                carts.clear();
                User u = (User) SessionUntil.get(request, "USER");
                if (u != null)
                    response.sendRedirect("/user-profile#panel22");
                else
                    response.sendRedirect("/carts");
            } else {
                request.setAttribute("id", vnp_TxnRef);
                errors.add("Có lỗi xảy ra, vui lòng thử lại");
                new LogDAO().saveLogInfo(request, "Thanh toán đơn hàng " + oder.getId() + " thất bại", VnpayReturnController.class);
                request.setAttribute("errors", errors);
                request.getRequestDispatcher("/views/web/vnpay/vnpay_pay.jsp").include(request, response);
            }

        } else {
            SessionUntil.set(request, "message", "Có lỗi xảy ra, vui lòng thử lại");
            new LogDAO().saveLogInfo(request, "Thanh toán đơn hàng " + oder.getId() + " thất bại", VnpayReturnController.class);

            SessionUntil.set(request, "type", "error");
            response.sendRedirect("/home");
        }

    }


    public Timestamp convertStringToTimestamp(String str_date) {
        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyyMMddHHmmss");
        try {
            java.util.Date parsedDate = dateFormat.parse("20230608013918");
            return new Timestamp(parsedDate.getTime());
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws
            ServletException, IOException {

    }
}
