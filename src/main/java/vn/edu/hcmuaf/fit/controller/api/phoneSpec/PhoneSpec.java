package vn.edu.hcmuaf.fit.controller.api.phoneSpec;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.model.common.Base;
import vn.edu.hcmuaf.fit.controller.api.specs.Spec;
import vn.edu.hcmuaf.fit.controller.api.phones.Phone;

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
        return new AbstractDAO<Spec>("specs").get(" and id = " + this.getSpecId(), Spec.class, null).get();
    }

    public Phone _phone() {
        return new AbstractDAO<Phone>("phones").get(" and id = " + this.getPhoneId(), Phone.class, null).get();
    }


}
