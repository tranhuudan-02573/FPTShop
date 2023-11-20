package vn.edu.hcmuaf.fit.api.cartItems;

import lombok.AllArgsConstructor;
import lombok.Data;

import java.util.ArrayList;
import java.util.List;

@Data
@AllArgsConstructor
public class CartView {

    private List<Cart2> cartItems;
    private int totalPriceOr;
    private int totalPriceSale;
    private int total;

    public CartView() {
        cartItems = new ArrayList<>();
    }

    public void add(Cart2 cart2) {
        cartItems.add(cart2);
    }


}


