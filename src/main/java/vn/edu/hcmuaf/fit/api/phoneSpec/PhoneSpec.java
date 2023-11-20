package vn.edu.hcmuaf.fit.api.phoneSpec;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.api.phones.Phone;
import vn.edu.hcmuaf.fit.api.phones.PhoneDAO;
import vn.edu.hcmuaf.fit.api.specs.Spec;
import vn.edu.hcmuaf.fit.api.specs.SpecDAO;
import vn.edu.hcmuaf.fit.commnon.Base;

import java.io.Serializable;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class PhoneSpec extends Base<PhoneSpec> implements Serializable {

    private Integer phoneId;

    private Integer specId;
    private String value;

    private Spec spec;

    public Spec getSpec() {
        return _spec();
    }

    public Spec _spec() {
        return SpecDAO.getInstance().get(" and id = " + this.getSpecId(), Spec.class, null).get();
    }

    public Phone _phone() {
        return PhoneDAO.getInstance().get(" and id = " + this.getPhoneId(), Phone.class, null).get();
    }


}
