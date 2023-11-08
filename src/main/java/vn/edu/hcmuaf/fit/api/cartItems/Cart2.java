package vn.edu.hcmuaf.fit.api.cartItems;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Cart2 {
    private String name;
    private int quantity;
    private String img;
    private String priceOr;
    private String priceSale;
    private String colorName;
    private int phoneId;
    private int colorId;
    private int capId;
}
