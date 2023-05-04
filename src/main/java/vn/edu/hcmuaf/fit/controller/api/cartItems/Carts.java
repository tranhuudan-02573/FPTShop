package vn.edu.hcmuaf.fit.controller.api.cartItems;

import lombok.AllArgsConstructor;
import lombok.Data;
import vn.edu.hcmuaf.fit.helper.FormatMoney;
import vn.edu.hcmuaf.fit.controller.api.colors.Color;
import vn.edu.hcmuaf.fit.controller.api.phones.Phone;
import vn.edu.hcmuaf.fit.controller.api.phoneCap.PhoneCap;
import vn.edu.hcmuaf.fit.controller.api.phoneColor.PhoneColor;

import java.util.ArrayList;
import java.util.List;
import java.util.Objects;

@Data
@AllArgsConstructor
public class Carts {
    private List<CartItem> cartItems;


    public Carts() {
        cartItems = new ArrayList<>();
    }


    public List<CartItem> merge(List<CartItem> carts) {

        if (cartItems.isEmpty()) return carts;
        else {
            for (CartItem c : carts) {
                if (getCartItem(c) == null) cartItems.add(c);
            }

            return this.cartItems;
        }
    }

    public CartView toCartView() {
        CartView cartView = new CartView();
        List<CartItem> cartItems = getAll(false);
        for (CartItem ci : cartItems
        ) {
            Phone phone = ci._phone();
            PhoneCap pc = ci._phoneCap();
            PhoneColor pColor = ci._phoneColor();
            Cart2 cart2 = new Cart2(pc.buildName(), ci.getQuantity(), phone.getThumbnail(), FormatMoney.format(ci.totalOr()), FormatMoney.format(ci.totalSale()), pColor._color().getName(), ci.getPhoneId(), ci.getColorId(), ci.getCapId());
            cartView.add(cart2);
        }
        cartView.setTotal(total());
        cartView.setTotalPriceOr(this.totalOr());
        cartView.setTotalPriceSale(this.totalSale());
        return cartView;
    }

    public int total() {
        int rs = 0;
        List<CartItem> cartItems = getAll(false);
        for (CartItem ci : cartItems
        ) {
            rs += ci.getQuantity();
        }
        return rs;
    }

    public static void main(String[] args) {
        List<CartItem> ci = new ArrayList<>();
        ci.add(new CartItem(1, 2, 2, false, null, 1));

        Carts c = new Carts(ci);
        c.remove(new CartItem(1, 2, 1, false, null, 1));
        System.out.println(c);
    }

    public List<Color> colors(CartItem c) {
        List<Color> rs = new ArrayList<>();
        List<CartItem> cartItem = get0(c);
        List<PhoneColor> phoneColors = c._phone()._colors();
        for (PhoneColor pc : phoneColors) {
            rs.add(pc._color());
        }
        if (!cartItem.isEmpty()) {
            for (int i = 0; i < rs.size(); i++) {
                for (CartItem ci : cartItem) {
                    if (ci.getColorId() == rs.get(i).getId()) {
                        rs.remove(i);
                    }
                }
            }
        }
        rs.add(c._color());
        return rs;
    }


    public int totalOr() {
        int rs = 0;
        List<CartItem> cartItems = getAll(false);
        for (CartItem c : cartItems) {
            rs += c.totalOr();
        }
        return rs;
    }

    public int totalSale() {
        int rs = 0;
        List<CartItem> cartItems = getAll(false);
        for (CartItem c : cartItems) {
            rs += c.totalSale();
        }
        return rs;
    }


    public List<CartItem> getAll(boolean save) {
        List<CartItem> rs = new ArrayList<>();
        for (CartItem c : cartItems) {
            if (c.getIsSave() == save) {
                rs.add(c);
            }
        }
        return rs;
    }


    public List<CartItem> get0(CartItem cartItem) {
        List<CartItem> rs = new ArrayList<>();
        List<CartItem> cartItems = getAll(false);
        for (CartItem ci : cartItems) {
            if (Objects.equals(ci.getPhoneId(), cartItem.getPhoneId()) && Objects.equals(ci.getCapId(), cartItem.getCapId()))
                rs.add(ci);
        }
        return rs;
    }

    CartItem getCartItem(CartItem cartItem) {
        List<CartItem> cartItems = getAll(false);
        for (CartItem ci : cartItems) {
            if (ci.getIsSave() == cartItem.getIsSave() && Objects.equals(ci.getPhoneId(), cartItem.getPhoneId()) && Objects.equals(ci.getColorId(), cartItem.getColorId()) && Objects.equals(ci.getCapId(), cartItem.getCapId())) {
                return ci;
            }
        }
        return null;
    }


    public void add(CartItem cartItem) {
        CartItem ci = getCartItem(cartItem);
        if (ci != null) ci.setQuantity(ci.getQuantity() + cartItem.getQuantity());
        else cartItems.add(cartItem);
    }

    public void remove(CartItem cartItem) {
        cartItems.remove(getCartItem(cartItem));
    }

    public void update(CartItem cartItem, CartItem colorIdU) {
        CartItem ci = getCartItem(cartItem);
        if (ci != null) {
            ci.setQuantity(colorIdU.getQuantity());
            ci.setColorId(colorIdU.getColorId());
        }
    }


}
