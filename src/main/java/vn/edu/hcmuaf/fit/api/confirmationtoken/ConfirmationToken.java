package vn.edu.hcmuaf.fit.api.confirmationtoken;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.api.orders.Order;
import vn.edu.hcmuaf.fit.api.orders.OrderDAO;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.api.users.UserDAO;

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
        return OrderDAO.getInstance().get("and id= " + this.orderId, Order.class, null).get();
    }


    public User _user() {
        return new UserDAO().get("and id= " + this.userId, User.class, null).get();
    }


}