package vn.edu.hcmuaf.fit.controller.web.cart;

import com.google.gson.Gson;
import com.google.gson.JsonObject;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.api.agency.Agency;
import vn.edu.hcmuaf.fit.api.agency.AgencyDAO;
import vn.edu.hcmuaf.fit.api.caps.Cap;
import vn.edu.hcmuaf.fit.api.cartItems.CartItem;
import vn.edu.hcmuaf.fit.api.cartItems.CartItemDAO;
import vn.edu.hcmuaf.fit.api.cartItems.Carts;
import vn.edu.hcmuaf.fit.api.colors.Color;
import vn.edu.hcmuaf.fit.api.confirmationtoken.ConfirmationToken;
import vn.edu.hcmuaf.fit.api.confirmationtoken.ConfirmationTokenDAO;
import vn.edu.hcmuaf.fit.api.customer.Customer;
import vn.edu.hcmuaf.fit.api.customer.CustomerDAO;
import vn.edu.hcmuaf.fit.api.orderDetail.OrderDetail;
import vn.edu.hcmuaf.fit.api.orderDetail.OrderDetailDAO;
import vn.edu.hcmuaf.fit.api.orders.Order;
import vn.edu.hcmuaf.fit.api.orders.OrderDAO;
import vn.edu.hcmuaf.fit.api.phoneCap.PhoneCapDAO;
import vn.edu.hcmuaf.fit.api.phones.Phone;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.api.users.UserDAO;
import vn.edu.hcmuaf.fit.commnon.Base;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.helper.Statics;
import vn.edu.hcmuaf.fit.helper.mail.MailReceipt;
import vn.edu.hcmuaf.fit.helper.pdf.GenderPdf;
import vn.edu.hcmuaf.fit.until.CookieUntil;
import vn.edu.hcmuaf.fit.until.SessionUntil;
import vn.edu.hcmuaf.fit.until.TranportUntil;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.Serializable;
import java.net.URISyntaxException;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

@WebServlet(urlPatterns = {"/payment"})
public class PaymentController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        response.setStatus(HttpServletResponse.SC_NOT_FOUND);
        request.getRequestDispatcher("/views/web/_404.jsp").forward(request, response);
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
        Agency agency = AgencyDAO.getInstance().getMin(Integer.parseInt(ProvinceID), Integer.parseInt(DistrictID), WardID);
        Order order = new Order();
        Order2 order2 = new Order2();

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
                CookieUntil.add("xa", agency.getWardCode() + "", 3, response);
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
            UserDAO.getInstance()
                    .update(user);
            page = "/user-profile#panel22";
        } else {
            Customer customer = new Customer();
            customer.setEmail(cusEmail);
            customer.setAddress(cusAddress);
            customer.setPhone(cusPhone);
            customer.setName(cusName);
            customer.setGender(cusGender.equals("true"));
            int idcus = CustomerDAO.getInstance
                    ().save(customer);
            order.setCustomerId(idcus);
            page = "/carts";
        }

        int id = OrderDAO.getInstance()
                .save(order);
        List<OrderDetail2> orderItems = new ArrayList<>();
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
            orderItems.add(new OrderDetail2(oderDetail, item._phone(), item._color(), item._cap()));

            PhoneCapDAO.getInstance()
                    .updateSL(item.getPhoneId(), item.getCapId(), item.getQuantity());

            OrderDetailDAO.getInstance
                    ().save(oderDetail);

            CartItemDAO.getInstance().delete(item);

        }

        if (Boolean.parseBoolean(pay)) {
            request.setAttribute("id", id);
            request.getRequestDispatcher("/views/web/vnpay/vnpay_pay.jsp").include(request, response);
        } else {
            ConfirmationToken token = new ConfirmationToken();
            token.setToken(UUID.randomUUID().toString());
            token.setOrderId(id);

            ConfirmationTokenDAO.getInstance()
                    .save2(token);
//            String emailTo = request.getParameter("email");
//            if (emailTo != null) {
//                StringBuilder result = new StringBuilder();
//                InputStream is = new URL(AssetProperties.getBaseUrl() + "views/web/content_mail/active_user.jsp").openStream();
//                BufferedReader netIn = new BufferedReader(new InputStreamReader(is, StandardCharsets.UTF_8));
//                String line = "";
//                String link = AssetProperties.getBaseUrl() + "activeAccountSuccess";
//                while ((line = netIn.readLine()) != null) {
//                    String old = "#baseurl#";
//                    if (line.contains(old)) {
//                        line = line.replaceAll(old, link);
//                    }
//                    result.append(line.trim());
//                }
//                boolean test = se.sendEmail(emailTo, result.toString());
//                if (test) {
//                    RequestDispatcher rd = request.getRequestDispatcher("/user-home");
//                    rd.forward(request, response);
//                }
            order2.setOrder(order);
            order2.setOrderDetails(orderItems);
            carts.clear();
            System.out.println(carts.getAll(false).size());
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "Kiểm tra email để xem chi tiết đơn hàng và xác nhận đặt hàng");
            File file = getResourceFile(request);
            boolean check = GenderPdf.generatePDF(order2, file);
            MailReceipt.send(cusEmail, file.getAbsolutePath(), token.getToken());
            response.sendRedirect(page);

        }
    }

    private File getResourceFile(HttpServletRequest request) {
        ServletContext context = request.getServletContext();
        String fullPath = context.getRealPath("/template/invoice.pdf");
        System.out.println(fullPath);
        return new File(fullPath);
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

        Order order = OrderDAO.getInstance()
                .get(" and id = " + id, Order.class, null).get();

        OrderDAO.getInstance()
                .huy(order);


        PrintWriter out = resp.getWriter();
        out.print(jsonObject);
        out.flush();


    }

    public static String fillID(String id) {
        StringBuilder re = new StringBuilder();
        while ((id.length() + re.length()) < 4) {
            re.append("0");
        }
        return re + id;
    }


    @AllArgsConstructor
    @Data
    public class Order2 extends Base<vn.edu.hcmuaf.fit.api.orders.Order> implements Serializable {

        private Order order;
        private List<OrderDetail2> orderDetails;

        public Order2() {
            orderDetails = new ArrayList<>();
        }

        public void add(OrderDetail oderDetail) {
            orderDetails.add(new OrderDetail2(oderDetail, oderDetail._phone(), oderDetail._color(), oderDetail._cap()));
        }
    }

    @AllArgsConstructor
    @NoArgsConstructor
    @Data
    public class OrderDetail2 extends Base<vn.edu.hcmuaf.fit.api.orders.Order> implements Serializable {
        private OrderDetail orderDetail;
        private Phone phone;
        private Color color;
        private Cap cap;
    }

}
