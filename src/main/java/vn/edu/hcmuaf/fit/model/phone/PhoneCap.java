package vn.edu.hcmuaf.fit.model.phone;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.model.common.Base;

import java.io.Serializable;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class PhoneCap extends Base<PhoneCap> implements Serializable {

    private Integer phoneId;

    private Integer capId;
    private Cap cap;
    private Integer priceOr;
    private Integer priceSale;
    private Integer quantity;


    public Cap getCap() {
        return _cap();
    }

    public Cap _cap() {
        return new AbstractDAO<Cap>("caps").get(" and id = " + this.capId, Cap.class, null).get();
    }


    public Phone _phone() {
        return new AbstractDAO<Phone>("phones").get(" and id = " + this.phoneId, Phone.class, null).get();
    }

    public String buildName() {
        return _phone().getName() + " - " + _cap().getName();
    }


}
