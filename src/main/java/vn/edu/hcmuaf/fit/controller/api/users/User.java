package vn.edu.hcmuaf.fit.controller.api.users;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.controller.api.actions.Action;
import vn.edu.hcmuaf.fit.controller.api.cartItems.CartItem;
import vn.edu.hcmuaf.fit.controller.api.cartItems.CartItemDAO;
import vn.edu.hcmuaf.fit.controller.api.cartItems.Carts;
import vn.edu.hcmuaf.fit.controller.api.orderDetail.OrderDetail;
import vn.edu.hcmuaf.fit.controller.api.orders.Order;
import vn.edu.hcmuaf.fit.controller.api.orders.OrderDAO;
import vn.edu.hcmuaf.fit.controller.api.permissionAction.PermissionAction;
import vn.edu.hcmuaf.fit.controller.api.phones.Phone;
import vn.edu.hcmuaf.fit.controller.api.reviews.Review;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.model.common.Base;
import vn.edu.hcmuaf.fit.model.common.UserTracker;

import javax.servlet.http.HttpSessionBindingEvent;
import javax.servlet.http.HttpSessionBindingListener;
import java.io.Serializable;
import java.sql.Timestamp;
import java.util.List;
import java.util.Optional;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class User extends Base<User> implements Serializable, HttpSessionBindingListener {
    private String name;
    private String password;
    private Boolean isDelete;
    private Integer restored_by;
    private Boolean enable;
    private Timestamp restored_at;
    private String avatar;
    private String phone;
    private String address;
    private boolean gender;
    private boolean active;
    private String email;
    private Boolean method_pass;

    private String permission;


//    public User _deleteBy() {
//        return new UserDAO().get(" and id=" + this.deleted_by, User.class, null).orElse(null);
//    }


//    public void setUserState(String state) {
//        this.user_stateId = new StateDAO().get(" and name='" + state + "'", State.class, null).get().getId();
//    }


    public Action get(String v) {
        List<PermissionAction> acs = _actions();
        for (PermissionAction a : acs
        ) {
            if (a._action().getCode().equals(v)) return a._action();
        }
        return null;

    }

//    public State _userState() {
//        return new StateDAO().get(" and id=" + this.user_stateId, State.class, null).get();
//    }


    public List<PermissionAction> _actions() {
        return new AbstractDAO<PermissionAction>("permission_action").list(" and userId =" + this.id, PermissionAction.class, null, null, null, null);
    }

    public boolean isBuy(int id) {
        Optional<Order> or = new OrderDAO().get(" and userId =" + this.id, Order.class, null);
        if (or.isPresent()) {
            List<OrderDetail> od = or.get()._orderDetails();
            for (OrderDetail o : od
            ) {
                if (o.getPhoneId() == id)
                    return true;
            }
        }
        return false;
    }

    public Timestamp nearBuy() {
        Order order = new AbstractDAO<Order>("orders").get("  and userId =" + this.id + " order by created_at desc limit 1", Order.class, null).orElse(null);

        return (order != null) ? order.getCreated_at() : null;
    }


    public Timestamp nearWish() {
        Order order = new AbstractDAO<Order>("cart_items").get("and cart_items.isSave =true   and userId =" + this.id + " order by created_at desc limit 1", Order.class, null).orElse(null);
        return (order != null) ? order.getCreated_at() : null;
    }

    public List<Review> _reviews() {
        return new AbstractDAO<Review>("reviews").list(" and userId =" + this.id, Review.class, null, null, null, null);
    }

    public List<Phone> _phones() {
        return new AbstractDAO<Phone>("phones").list(" and userId =" + this.id, Phone.class, null, null, null, null);
    }


    public List<Order> _orders() {
        return new AbstractDAO<Order>("orders").list(" and userId = " + this.id, Order.class, null, null, null, null);
    }

    public List<CartItem> _carts() {
        return new CartItemDAO().list("and userId =" + this.id, CartItem.class, null, null, null, null);
    }


    @Override
    public void valueBound(HttpSessionBindingEvent event) {
        UserTracker.addUser(this);
        String attributeName = event.getName();
        Object attributeValue = event.getValue();
        if (attributeName.equals(Variable.Global.USER.toString())) {
            Carts cart = (Carts) event.getSession().getAttribute(Variable.Global.CART.toString());
            User user = (User) event.getValue();
            cart.merge(_carts());
        }
    }

    @Override
    public void valueUnbound(HttpSessionBindingEvent event) {
        UserTracker.removeUser(this);
        String attributeName = event.getName();
        Object attributeValue = event.getValue();
        if (attributeName.equals(Variable.Global.USER.toString())) {
            Carts cart = (Carts) event.getSession().getAttribute(Variable.Global.CART.toString());
            User user = (User) event.getValue();
            List<CartItem> cartItems = cart.getCartItems();

            new CartItemDAO().deleteAll(user);

            for (CartItem c : cartItems
            ) {
                c.setUserId(user.getId());
                new CartItemDAO().save(c);
            }
        }
    }
}
