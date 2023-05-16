/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package vn.edu.hcmuaf.fit.controller.api.orderDetail;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.controller.api.caps.Cap;
import vn.edu.hcmuaf.fit.controller.api.caps.CapDAO;
import vn.edu.hcmuaf.fit.controller.api.colors.Color;
import vn.edu.hcmuaf.fit.controller.api.colors.ColorDAO;
import vn.edu.hcmuaf.fit.controller.api.orders.Order;
import vn.edu.hcmuaf.fit.controller.api.phoneCap.PhoneCap;
import vn.edu.hcmuaf.fit.controller.api.phoneCap.PhoneCapDAO;
import vn.edu.hcmuaf.fit.controller.api.phoneColor.PhoneColor;
import vn.edu.hcmuaf.fit.controller.api.phoneColor.PhoneColorDAO;
import vn.edu.hcmuaf.fit.controller.api.phones.Phone;
import vn.edu.hcmuaf.fit.controller.api.phones.PhoneDAO;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.model.common.Base;

import java.io.Serializable;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class OrderDetail extends Base<OrderDetail> implements Serializable {
    private Integer orderId;
    private Integer quantity;
    private Integer priceOr;
    private Integer priceSale;
    private Integer phoneId;
    private Integer colorId;
    private Integer capId;
<<<<<<< Updated upstream
    private Integer totalPrice;
    private Integer priceUnitOr;
    private Integer priceUnitSale;
=======
>>>>>>> Stashed changes

    public PhoneColor getPhoneColor() {
        return _phoneColor();
    }

    public PhoneCap getPhoneCap() {
        return _phoneCap();
    }

    private PhoneCap _phoneCap() {
        return new PhoneCapDAO().get(" and phoneId=" + this.phoneId + " and capId=" + this.capId, PhoneCap.class, null).get();
    }

    private PhoneColor _phoneColor() {
        return new PhoneColorDAO().get(" and phoneId=" + this.phoneId + " and colorId=" + this.colorId, PhoneColor.class, null).get();
    }

    public Order getOrder() {
        return _order();
    }

    public Phone getPhone() {
        return _phone();
    }

    public Color getColor() {
        return _color();
    }

    public Cap getCap() {
        return _cap();
    }

    public Phone _phone() {
        return new PhoneDAO().get(" and id=" + this.phoneId, Phone.class, null).get();
    }

    public Color _color() {
        return new ColorDAO().get(" and id=" + this.colorId, Color.class, null).get();
    }

    public Cap _cap() {
        return new CapDAO().get(" and id=" + this.capId, Cap.class, null).get();
    }

    public Order _order() {
        return new AbstractDAO<Order>("orders").get(" and id =" + this.orderId, Order.class, null).get();
    }


<<<<<<< Updated upstream
=======
    public BigDecimal getTotal() {
        BigDecimal total = new BigDecimal(priceSale * quantity);
        return total;
    }


>>>>>>> Stashed changes
}
