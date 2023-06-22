package vn.edu.hcmuaf.fit.controller.api.phoneCap;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.controller.api.agency.Agency;
import vn.edu.hcmuaf.fit.controller.api.agency.AgencyDAO;
import vn.edu.hcmuaf.fit.controller.api.caps.Cap;
import vn.edu.hcmuaf.fit.controller.api.phones.Phone;
import vn.edu.hcmuaf.fit.controller.api.phones.PhoneDAO;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.model.common.Base;

import java.io.Serializable;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class PhoneCap extends Base<PhoneCap> implements Serializable {

    private Integer phoneId;

    private Integer capId;
    //    private Cap cap;
    private Integer priceOr;
    private Integer priceSale;
    private Integer quantity;
    private Integer agencyId;
    private String status;
    private Integer priceImp;

    public Agency _agency() {
        return new AgencyDAO().get(" and id = " + this.agencyId, Agency.class, null).get();
    }


//    public Cap getCap() {
//        return _cap();
//    }

    public Cap _cap() {
        return new AbstractDAO<Cap>("caps").get(" and id = " + this.capId, Cap.class, null).get();
    }


    public Phone _phone() {
        return new PhoneDAO().get(" and id = " + this.phoneId, Phone.class, null).get();
    }

    public String buildName() {
        return _phone().getName() + " - " + _cap().getName();
    }


}
