package vn.edu.hcmuaf.fit.model.cart;

import lombok.AllArgsConstructor;
import lombok.Data;
import vn.edu.hcmuaf.fit.model.common.Base;
import vn.edu.hcmuaf.fit.model.phone.Color;
import vn.edu.hcmuaf.fit.model.phone.PhoneColor;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Data
@AllArgsConstructor
public class Carts extends Base<Carts> {
    private Map<String, CartItem> cartItemIntegerMap;

    public Carts() {
        cartItemIntegerMap = new HashMap<>();
    }

    public String[] name(String s) {
        return s.split("-");
    }


    public int cartItems2() {
        List<String> ci = new ArrayList<>(cartItemIntegerMap.keySet());
        int rs = 0;
        for (String c : ci
        ) {
            if (name(c)[3] == "false")
                rs += cartItemIntegerMap.get(c).getQuantity();
        }

        return rs;
    }

    public int count(boolean save) {
        List<String> ci = new ArrayList<>(cartItemIntegerMap.keySet());
        int rs = 0;
        for (String c : ci
        ) {
            if (Boolean.parseBoolean(name(c)[3]) == save)
                rs++;
        }

        return rs;
    }

    public Map<String, CartItem> merge(Carts carts) {

        this.cartItemIntegerMap.putAll(carts.getCartItemIntegerMap());
        return this.cartItemIntegerMap;
    }

    public List<Color> colors(CartItem c) {
        List<Color> rs = new ArrayList<>();
        List<CartItem> cartItem = new ArrayList<>(get0(c));

        for (PhoneColor pc : c._phone()._colors()
        ) {
            rs.add(pc._color());
        }
        if (!cartItem.isEmpty()) {
            for (int i = 0; i < rs.size(); i++) {
                for (CartItem ci : cartItem
                ) {
                    if (ci.getColorId() == rs.get(i).getId()) {
                        rs.remove(i);
                    }
                }
            }
        }
        rs.add(c._color());
        return rs;
    }


    public int total() {
        int rs = 0;
        List<CartItem> cart = new ArrayList<>(cartItemIntegerMap.values());
        for (CartItem c : cart
        ) {
            if (!c.getSave()) {
                rs += c.price() * c.getQuantity();
            }
        }
        return rs;
    }


    public String get(String cartItem) {

        List<String> a = new ArrayList<>(cartItemIntegerMap.keySet());

        for (String s : a
        ) {
            if (compare(s, cartItem) != null) return s;
        }

        return null;
    }

    public String compare(String a, String c) {

        String[] ss = c.split("-");
        String[] ss2 = a.split("-");

        if (Boolean.parseBoolean(ss2[3]) == Boolean.parseBoolean(ss[3]) && Integer.parseInt(ss2[0]) == Integer.parseInt(ss[0]) && Integer.parseInt(ss2[2]) == Integer.parseInt(ss[2]) && Integer.parseInt(ss2[1]) == Integer.parseInt(ss[1]))
            return c;
        return null;
    }

    public List<CartItem> get0(CartItem cartItem) {
        List<CartItem> rs = new ArrayList<>();

        List<CartItem> keys = new ArrayList<>(cartItemIntegerMap.values());
        for (CartItem ci : keys
        ) {
            if (ci.getSave() == cartItem.getSave() && ci.getPhoneId() == cartItem.getPhoneId())
                rs.add(ci);
        }
        return rs;
    }


    public void add(CartItem cartItem) {

        if (cartItemIntegerMap.containsKey(cartItem.buidName())) {
            int total = cartItemIntegerMap.get(cartItem.buidName()).getQuantity() + cartItem.getQuantity();
            cartItem.setQuantity(total);
            cartItemIntegerMap.put(cartItem.buidName(), cartItem);
        } else {
            cartItemIntegerMap.put(cartItem.buidName(), cartItem);
        }
    }

    public void remove(String cartItem) {
        cartItemIntegerMap.remove(get(cartItem));
    }

    public void update(CartItem cartItem, CartItem colorIdU) {

        if (get(cartItem.buidName()) != null) {
            cartItemIntegerMap.remove(cartItem.buidName());
            cartItemIntegerMap.put(cartItem.buidName(), cartItem);
        }
    }

    public List<CartItem> carts() {
        List<CartItem> rs = new ArrayList<>();

        List<CartItem> c = new ArrayList<>(cartItemIntegerMap.values());
        for (CartItem ci : c
        ) {
            if (!ci.getSave()) rs.add(ci);

        }

        return rs;

    }


}
