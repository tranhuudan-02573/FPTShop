package vn.edu.hcmuaf.fit.controller.api.confirmationtoken;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.controller.api.orders.Order;
import vn.edu.hcmuaf.fit.controller.api.orders.OrderDAO;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;

import java.io.Serializable;
import java.sql.Timestamp;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class ConfirmationToken implements Serializable {
    private Integer id;
    private String token;
    private Timestamp created_at;
    private Timestamp expired_at;
    private Timestamp confirmed_at;
    private Integer userId;
    private String method;
    private Integer orderId;

    public Order _order() {
        return new OrderDAO().get("and id= " + this.orderId, Order.class, null).get();
    }


    public static void delActiveCode(String code) {
        String sql = "DELETE FROM confirmationtoken  WHERE token='" + code + "'";
        new AbstractDAO<ConfirmationToken>("").delete(sql, null);
    }


    public static boolean checkExpired_at(String name) {
        String sql = " and token='" + name + "'";
        ConfirmationToken confirmationToken = new AbstractDAO<ConfirmationToken>("confirmationtoken").get(sql, ConfirmationToken.class, null).get();
        System.out.println(confirmationToken);
        if (confirmationToken.getExpired_at().after(new Timestamp(System.currentTimeMillis()))) return true;
        return false;
    }

    public User _user() {
        return new UserDAO().get("and id= " + this.userId, User.class, null).get();
    }


}