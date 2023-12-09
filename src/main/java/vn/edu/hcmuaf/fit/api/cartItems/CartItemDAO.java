package vn.edu.hcmuaf.fit.api.cartItems;

import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;

import java.sql.Timestamp;

public class CartItemDAO extends AbstractDAO<CartItem> {
    public CartItemDAO() {
        super("cart_items");
    }

    private static CartItemDAO instance;

    public static CartItemDAO getInstance() {
        if (instance == null) {
            instance = new CartItemDAO();
        }
        return instance;
    }

    public void save(CartItem c) {
        c.setCreated_at(new Timestamp(System.currentTimeMillis()));
        c.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        insert(" insert into cart_items(phoneId,colorId,`quantity`,`isSave`,userId,created_at,updated_at,capId) values(:t.phoneId,:t.colorId,:t.quantity,:t.isSave,:t.userId,:t.created_at,:t.updated_at,:t.capId)", c);
    }

    public void delete(CartItem c) {
        delete(" delete from cart_items where phoneId=:t.phoneId and colorId = :t.colorId and userId =:t.userId ", c);
    }

    public boolean deleteAll(User c) {
        delete(" delete from cart_items where userId =" + c.getId(), null);
        return true;
    }

}
