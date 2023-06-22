package vn.edu.hcmuaf.fit.controller.api.cartItems;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.controller.api.caps.Cap;
import vn.edu.hcmuaf.fit.controller.api.colors.Color;
import vn.edu.hcmuaf.fit.controller.api.phones.PhoneDAO;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.controller.api.caps.CapDAO;
import vn.edu.hcmuaf.fit.controller.api.phoneCap.PhoneCap;
import vn.edu.hcmuaf.fit.controller.api.phoneCap.PhoneCapDAO;
import vn.edu.hcmuaf.fit.controller.api.phoneColor.PhoneColor;
import vn.edu.hcmuaf.fit.controller.api.phoneColor.PhoneColorDAO;
import vn.edu.hcmuaf.fit.model.common.Base;
import vn.edu.hcmuaf.fit.controller.api.phones.Phone;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class CartItem extends Base<CartItem> {
    private Integer phoneId;
    private Integer colorId;
    private Integer quantity;
    private Boolean isSave;
    private Integer userId;
    private Integer capId;


    public CartItem(int phoneId, int colorId, Boolean isSave, int capId) {
        this.phoneId = phoneId;
        this.colorId = colorId;
        this.isSave = isSave;
        this.capId = capId;
    }


    public int totalSale() {
        return _phoneCap().getPriceSale() * this.quantity;
    }

    public int totalOr() {
        return _phoneCap().getPriceOr() * this.quantity;
    }


    public Cap _cap() {
        return new CapDAO().get(" and id=" + this.capId, Cap.class, null).get();
    }


    public Color _color() {
        return new AbstractDAO<Color>("colors").get(" and id = " + this.colorId, Color.class, null).get();
    }

    public Phone _phone() {
        return new PhoneDAO().get(" and id =" + this.phoneId, Phone.class, null).orElse(null);
    }


    public PhoneCap _phoneCap() {
        return new PhoneCapDAO().get(" and phoneId = " + this.phoneId + " and capId = " + this.capId, PhoneCap.class, null).orElse(null);
    }

    public PhoneColor _phoneColor() {
        return new PhoneColorDAO().get(" and phoneId = " + this.phoneId + " and colorId = " + this.colorId, PhoneColor.class, null).orElse(null);
    }

}
