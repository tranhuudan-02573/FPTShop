package vn.edu.hcmuaf.fit.controller.api.orderDetail;

import org.json.JSONObject;
import vn.edu.hcmuaf.fit.helper.FormatMoney;
import vn.edu.hcmuaf.fit.helper.FormatTime;
import vn.edu.hcmuaf.fit.until.TranportUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.net.URISyntaxException;
import java.sql.Timestamp;

@WebServlet(name = "OrderDetailController", value = "/OrderDetailController")
public class OrderDetailController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String id = request.getParameter("id");
        OrderDetail od = new OrderDetailDAO().get(" and id =" + id, OrderDetail.class, null).get();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");

        JSONObject jsonObject = new JSONObject();
        jsonObject.put("order-id", od.getOrderId());
        jsonObject.put("order-detail-id", od.getId());
        jsonObject.put("name", od.getPhoneCap().buildName());
        jsonObject.put("color", od.getPhoneColor()._color().getName());
        jsonObject.put("quantity", od.getQuantity());
        jsonObject.put("priceOr", FormatMoney.format(od.getPriceOr()));
        jsonObject.put("priceSale", FormatMoney.format(od.getPriceSale()));
        jsonObject.put("total", FormatMoney.format(od.getTotalPrice()));
        jsonObject.put("weight", od.getPhone().getWeight() + "g x " + od.getPhone().getWidth() + "cm x " + od.getPhone().getWeight() + "cm x " + od.getPhone().getLength() + " cm");
        jsonObject.put("fee", FormatMoney.format(od._order().getFeeship()));
        jsonObject.put("time-create", FormatTime.format(od._order().getCreated_at(), false));
        jsonObject.put("time-ship", FormatTime.format(od._order().getTimeTran(), false));
        jsonObject.put("phone", od._order().getPhone());
        jsonObject.put("address", od._order().getUserId() != null ? od._order()._user().getAddress() : od._order()._customer().getAddress());
        try {
            jsonObject.put("address2", "tỉnh:" + TranportUntil.getNameTinh(request, od._order().getProvinceID()) + " huyện: " + TranportUntil.getNameHuyen(request, od._order().getProvinceID(), od._order().getDistrictID()) + " xã: " + TranportUntil.getNameXa(request, od._order().getProvinceID(), od._order().getDistrictID(), od._order().getWardCode()));
        } catch (URISyntaxException e) {
            throw new RuntimeException(e);
        }
        jsonObject.put("discount", FormatMoney.format(od._order().getDiscount()));
        jsonObject.put("totalmount", od._order().getTotalMount());
        jsonObject.put("length", od._order().getLength() + " cm");
        jsonObject.put("weight2", od._order().getWeight() + " g");
        jsonObject.put("height", od._order().getHeight() + " cm");
        jsonObject.put("width", od._order().getWidth() + " cm");
        jsonObject.put("status", od._order().getStatus());
        jsonObject.put("img", od.getPhoneColor().getImg());
        jsonObject.put("huy", new Timestamp(System.currentTimeMillis()).before(od._order().getTimeTran()) && od._order().getTranportId() != null && od._order().getStatus().equalsIgnoreCase("Đang vận chuyển"));
        response.getWriter().write(jsonObject.toString());

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
