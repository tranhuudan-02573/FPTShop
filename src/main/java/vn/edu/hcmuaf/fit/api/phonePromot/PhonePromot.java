package vn.edu.hcmuaf.fit.api.phonePromot;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.api.phones.Phone;
import vn.edu.hcmuaf.fit.api.phones.PhoneDAO;
import vn.edu.hcmuaf.fit.api.promots.Promot;
import vn.edu.hcmuaf.fit.api.promots.PromotDAO;
import vn.edu.hcmuaf.fit.commnon.Base;

import java.io.Serializable;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class PhonePromot extends Base<PhonePromot> implements Serializable {


    private Integer phoneId;

    private Integer promotId;
    private Promot promot;

    public Promot getPromot() {
        return _promot();
    }

    public Promot _promot() {
        return PromotDAO.getInstance().get(" and id = " + this.getPromotId(), Promot.class, null).get();
    }

    public Phone _phone() {
        return PhoneDAO.getInstance().get(" and id = " + this.getPhoneId(), Phone.class, null).get();
    }

}
