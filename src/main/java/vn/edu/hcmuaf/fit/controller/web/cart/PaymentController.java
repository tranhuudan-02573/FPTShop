package vn.edu.hcmuaf.fit.controller.web.cart;

import com.google.gson.Gson;
import com.google.gson.JsonObject;
import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.controller.api.agency.Agency;
import vn.edu.hcmuaf.fit.controller.api.agency.AgencyDAO;
import vn.edu.hcmuaf.fit.controller.api.cartItems.CartItem;
import vn.edu.hcmuaf.fit.controller.api.cartItems.CartItemDAO;
import vn.edu.hcmuaf.fit.controller.api.cartItems.Carts;
import vn.edu.hcmuaf.fit.controller.api.confirmationtoken.ConfirmationToken;
import vn.edu.hcmuaf.fit.controller.api.confirmationtoken.ConfirmationTokenDAO;
import vn.edu.hcmuaf.fit.controller.api.customer.Customer;
import vn.edu.hcmuaf.fit.controller.api.customer.CustomerDAO;
import vn.edu.hcmuaf.fit.controller.api.orderDetail.OrderDetail;
import vn.edu.hcmuaf.fit.controller.api.orderDetail.OrderDetailDAO;
import vn.edu.hcmuaf.fit.controller.api.orders.Order;
import vn.edu.hcmuaf.fit.controller.api.orders.OrderDAO;
import vn.edu.hcmuaf.fit.controller.api.phoneCap.PhoneCapDAO;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;
import vn.edu.hcmuaf.fit.helper.MailReceipt;
import vn.edu.hcmuaf.fit.helper.Statics;
import vn.edu.hcmuaf.fit.until.CookieUntil;
import vn.edu.hcmuaf.fit.until.SessionUntil;
import vn.edu.hcmuaf.fit.until.TranportUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.net.URISyntaxException;
import java.sql.Timestamp;
import java.util.List;
import java.util.UUID;

@WebServlet(urlPatterns = {"/payment"})
public class PaymentController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String pay = request.getParameter("pay");
        String page = "";
        Statics.visits.putIfAbsent("Trang thanh toán", Statics.visits.getOrDefault("Trang thanh toán", 0) + 1);

        Carts carts = (Carts) SessionUntil.get(request, Variable.Global.CART.toString());
        List<CartItem> cartItems = carts.getAll(false);
        User user = (User) SessionUntil.get(request, Variable.Global.USER.toString());
        String cusEmail = request.getParameter("cus-email");
        String cusGender = request.getParameter("gender");
        String cusName = request.getParameter("cus-name");
        String cusPhone = request.getParameter("cus-phone");
        String cusAddress = request.getParameter("cus-address");
        String ProvinceID = request.getParameter("ProvinceID");
        String DistrictID = request.getParameter("DistrictID");
        String WardID = request.getParameter("WardCode");
        Agency agency = new AgencyDAO().getMin(Integer.parseInt(ProvinceID), Integer.parseInt(DistrictID), WardID);
        Order order = new Order();
        order.setDiscount(carts.totalOr() - carts.totalSale());
        order.setPriceOr(carts.totalOr());
        order.setPriceSale(carts.totalSale());
        order.setPhone(cusPhone);
        order.setEmail(cusEmail);
        order.setProvinceID(Integer.parseInt(ProvinceID));
        order.setDistrictID(Integer.parseInt(DistrictID));
        order.setWardCode(WardID);
        order.setFeeship(carts.totalFee(request, agency, Integer.parseInt(DistrictID), WardID));
        order.setProvinceID(Integer.parseInt(ProvinceID));
        order.setDistrictID(Integer.parseInt(DistrictID));
        order.setWardCode(WardID);
        order.setTimeTran(carts.totalTime(request, agency, Integer.parseInt(DistrictID), WardID));
        order.setWidth(carts.totalTran("Wi"));
        order.setHeight(carts.totalTran("H"));
        order.setLength(carts.totalTran("L"));
        order.setWeight(carts.totalTran("We"));

        try {
            if (TranportUntil.check(Integer.parseInt(ProvinceID), Integer.parseInt(DistrictID), WardID)) {
                CookieUntil.add("tinh", agency.getProvinceID() + "", 3, response);
                CookieUntil.add("huyen", agency.getDistrictID() + "", 3, response);
                CookieUntil.add("xa", agency.getWardCode(), 3, response);
            }
        } catch (URISyntaxException e) {
            throw new RuntimeException(e);
        }
        order.setBillerId(agency.getUserId());
        order.setTotalMount(cartItems.size());
        order.setAgencyId(agency.getId());
        order.setMethod(Boolean.parseBoolean(pay) ? "Thanh toán trực tuyến" : "Thanh toán khi nhận hàng");
        order.setTotal(carts.totalSale() + carts.totalFee(request, agency, Integer.parseInt(DistrictID), WardID));
        order.setStatus("Chờ xác nhận");
        if (user != null) {
            order.setUserId(user.getId());
            user.setAddress(cusAddress);
            user.setName(cusName);
            user.setGender(cusGender.equals("true"));
            new UserDAO().update(user);
            page = "/user-profile#panel22";
        } else {
            Customer customer = new Customer();
            customer.setEmail(cusEmail);
            customer.setAddress(cusAddress);
            customer.setPhone(cusPhone);
            customer.setName(cusName);
            customer.setGender(cusGender.equals("true"));
            int idcus = new CustomerDAO().save(customer);
            order.setCustomerId(idcus);
            page = "/carts";
        }

        int id = new OrderDAO().save(order);

        for (CartItem item : cartItems) {
            // save cart Items
            OrderDetail oderDetail = new OrderDetail();

            oderDetail.setQuantity(item.getQuantity());
            oderDetail.setPriceOr(item.totalOr());
            oderDetail.setPriceSale(item.totalSale());
            oderDetail.setPhoneId(item.getPhoneId());
            oderDetail.setCapId(item.getCapId());
            oderDetail.setColorId(item.getColorId());
            oderDetail.setOrderId(id);
            oderDetail.setTotalPrice(item.totalSale());
            oderDetail.setPriceUnitOr(item._phoneCap().getPriceOr());
            oderDetail.setPriceUnitSale(item._phoneCap().getPriceSale());


            new PhoneCapDAO().updateSL(item.getPhoneId(), item.getCapId(), item.getQuantity());

            new OrderDetailDAO().save(oderDetail);

            new CartItemDAO().delete(item);

        }

        if (Boolean.parseBoolean(pay)) {
            request.setAttribute("id", id);
            request.getRequestDispatcher("/views/web/vnpay/vnpay_pay.jsp").include(request, response);
        } else {
            ConfirmationToken token = new ConfirmationToken();
            token.setToken(UUID.randomUUID().toString());
            token.setOrderId(id);

            new ConfirmationTokenDAO().save2(token);

            MailReceipt.send(cusEmail, id, token.getToken());
            carts.clear();
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "Kiểm tra email để xem chi tiết đơn hàng và xác nhận đặt hàng");
            new LogDAO().saveLogInfo(request, "Đã nhận email để xem chi tiết đơn hàng và xác nhận đặt hàng", PaymentController.class);
            response.sendRedirect(page);
        }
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
        new LogDAO().saveLogInfo(req, "Đã hủy đơn " + order.getId(), PaymentController.class);
        MailReceipt.send2(req, order.getEmail(), "Đã hủy thành công vào ngày " + new Timestamp(System.currentTimeMillis()));

        PrintWriter out = resp.getWriter();
        out.write(gson.toJson("Đã hủy đơn hàng"));

    }
}
