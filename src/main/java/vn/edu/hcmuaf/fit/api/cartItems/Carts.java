package vn.edu.hcmuaf.fit.api.cartItems;

import lombok.AllArgsConstructor;
import lombok.Data;
import vn.edu.hcmuaf.fit.api.agency.Agency;
import vn.edu.hcmuaf.fit.api.colors.Color;
import vn.edu.hcmuaf.fit.api.phoneCap.PhoneCap;
import vn.edu.hcmuaf.fit.api.phoneColor.PhoneColor;
import vn.edu.hcmuaf.fit.helper.format.FormatMoney;
import vn.edu.hcmuaf.fit.until.CookieUntil;
import vn.edu.hcmuaf.fit.until.TranportUntil;

import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.sql.Timestamp;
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

    public Integer totalFee(HttpServletRequest request, Agency a, int huyen, String xa) throws IOException {
        double we = totalTran("We");
        double wi = totalTran("Wi");
        double l = totalTran("L");
        double h = totalTran("H");

        Integer fee = TranportUntil.getCalculateFee(a.getDistrictID(), a.getWardCode(), huyen, xa, h, l, wi, we);
        return fee;

    }

    public Integer totalFeeDefault(HttpServletRequest request) throws IOException {
        double we = totalTran("We");
        double wi = totalTran("Wi");
        double l = totalTran("L");
        double h = totalTran("H");

        int fromhuyen = Integer.parseInt(Objects.requireNonNull(CookieUntil.get("huyen", request)));
        String fromXa = CookieUntil.get("xa", request);


        Integer fee = TranportUntil.getCalculateFee(fromhuyen, fromXa, fromhuyen, fromXa, h, l, wi, we);
        return fee;

    }


    public Timestamp totalTime(HttpServletRequest request, Agency a, int huyen, String xa) throws IOException {
        double we = totalTran("We");
        double wi = totalTran("Wi");
        double l = totalTran("L");
        double h = totalTran("H");

        Timestamp fee = TranportUntil.getLeadTime(a.getDistrictID(), a.getWardCode(), huyen, xa, h, l, wi, we);
        return fee;

    }

    public Timestamp totalTimeDefault(HttpServletRequest request) throws IOException {
        double we = totalTran("We");
        double wi = totalTran("Wi");
        double l = totalTran("L");
        double h = totalTran("H");

        int fromhuyen = Integer.parseInt(Objects.requireNonNull(CookieUntil.get("huyen", request)));
        String fromXa = CookieUntil.get("xa", request);

        Timestamp fee = TranportUntil.getLeadTime(fromhuyen, fromXa, fromhuyen, fromXa, h, l, wi, we);
        return fee;

    }

    public double totalTran(String c) {
        double rs = 0;

        for (CartItem ci : getAll(false)) {
            if (c.equalsIgnoreCase("L"))
                rs += ci._phone().getLength();
            else if (c.equalsIgnoreCase("We"))
                rs += ci._phone().getWeight();
            else if (c.equalsIgnoreCase("Wi"))
                rs += ci._phone().getWidth();
            else if (c.equalsIgnoreCase("H"))
                rs += ci._phone().getHeight();
        }


        return rs;
    }

    public Carts merge(List<CartItem> carts) {

        if (!carts.isEmpty()) {
            for (CartItem c : carts) {
                this.add(c);
            }
        }
        return this;

    }

    public CartView toCartView() {
        CartView cartView = new CartView();
        List<CartItem> cartItems = getAll(false);
        if (!cartItems.isEmpty()) {
            for (CartItem ci : cartItems) {
                PhoneCap pc = ci._phoneCap();
                PhoneColor pColor = ci._phoneColor();
                Cart2 cart2 = new Cart2(pc.buildName(), ci.getQuantity(), pColor.getImage(), FormatMoney.format(ci.totalOr()), FormatMoney.format(ci.totalSale()), pColor._color().getName(), ci.getPhoneId(), ci.getColorId(), ci.getCapId());
                cartView.add(cart2);
            }
        }
        cartView.setTotal(total());
        cartView.setTotalPriceOr(this.totalOr());
        cartView.setTotalPriceSale(this.totalSale());
        return cartView;
    }

    public int total() {
        int rs = 0;
        List<CartItem> cartItems = getAll(false);
        for (CartItem ci : cartItems) {
            rs += ci.getQuantity();
        }
        return rs;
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
        if (!cartItems.isEmpty()) {
            for (CartItem c : cartItems) {
                rs += c.totalOr();
            }
        }
        return rs;
    }

    public int totalSale() {
        int rs = 0;
        List<CartItem> cartItems = getAll(false);
        if (!cartItems.isEmpty()) {
            for (CartItem c : cartItems) {
                rs += c.totalSale();
            }
        }
        return rs;
    }


    public List<CartItem> getAll(boolean save) {
        List<CartItem> rs = new ArrayList<>();
        if (!cartItems.isEmpty()) {
            for (CartItem c : cartItems) {
                if (c.getIsSave() == save) {
                    rs.add(c);
                }
            }
        }
        return rs;
    }


    public List<CartItem> get0(CartItem cartItem) {
        List<CartItem> rs = new ArrayList<>();
        List<CartItem> cartItems = getAll(false);
        if (!cartItems.isEmpty()) {
            for (CartItem ci : cartItems) {
                if (Objects.equals(ci.getPhoneId(), cartItem.getPhoneId()) && Objects.equals(ci.getCapId(), cartItem.getCapId()))
                    rs.add(ci);
            }
        }
        return rs;
    }

    CartItem getCartItem(CartItem cartItem) {
        List<CartItem> cartItems = getAll(false);
        if (!cartItems.isEmpty()) {
            for (CartItem ci : cartItems) {
                if (ci.getIsSave() == cartItem.getIsSave() && Objects.equals(ci.getPhoneId(), cartItem.getPhoneId()) && Objects.equals(ci.getColorId(), cartItem.getColorId()) && Objects.equals(ci.getCapId(), cartItem.getCapId())) {
                    return ci;
                }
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
        cartItems.removeIf(ci -> ci.getIsSave() == cartItem.getIsSave() && Objects.equals(ci.getPhoneId(), cartItem.getPhoneId()) && Objects.equals(ci.getColorId(), cartItem.getColorId()) && Objects.equals(ci.getCapId(), cartItem.getCapId()));

    }

    public void update(CartItem cartItem, CartItem colorIdU) {
        CartItem ci = getCartItem(cartItem);
        if (ci != null) {
            ci.setQuantity(colorIdU.getQuantity());
            ci.setColorId(colorIdU.getColorId());
        }
    }


    public void clear() {
        if (!cartItems.isEmpty()) {
            for (int i = 0; i < cartItems.size(); i++) {
                if (!cartItems.get(i).getIsSave()) {
                    cartItems.remove(i);
                }
            }
        }

    }
}
