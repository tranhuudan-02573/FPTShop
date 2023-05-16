package vn.edu.hcmuaf.fit.controller.api.confirmationtoken;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.controller.api.orders.Order;
import vn.edu.hcmuaf.fit.controller.api.orders.OrderDAO;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;

import java.io.Serializable;
import java.sql.Timestamp;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class ConfirmationToken2 implements Serializable {
    private int id;
    private String token;
    private Timestamp created_at;
    private Timestamp confirmed_at;
    private Integer orderId;
    private String method;

    public Order _order() {
        return new OrderDAO().get("and id= " + this.orderId, Order.class, null).get();
    }


    public static void delActiveCode(String code) {
        String sql = "DELETE FROM confirmationtoken2  WHERE token='" + code + "'";
        new AbstractDAO<ConfirmationToken>("").delete(sql, null);
    }


    public static boolean checkExpired_at(String name) {
        String sql = " and token='" + name + "'";
        ConfirmationToken confirmationToken = new AbstractDAO<ConfirmationToken>("confirmationtoken2").get(sql, ConfirmationToken.class, null).get();
        System.out.println(confirmationToken);
        if (confirmationToken.getExpired_at().after(new Timestamp(System.currentTimeMillis()))) return true;
        return false;
    }


}