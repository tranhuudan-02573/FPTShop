package vn.edu.hcmuaf.fit.controller.api.phoneEndow;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.controller.api.endows.Endow;
import vn.edu.hcmuaf.fit.controller.api.endows.EndowDAO;
import vn.edu.hcmuaf.fit.controller.api.phones.Phone;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.model.common.Base;

import java.io.Serializable;
import java.sql.Timestamp;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class PhoneEndow extends Base<PhoneEndow> implements Serializable {


    private Integer phoneId;

    private Integer endowId;
    private Timestamp end_at;
    private Timestamp start_at;

    public Endow _endow() {
        return new EndowDAO().get(" and id = " + this.getEndowId(), Endow.class, null).get();
    }

    public Phone _phone() {
        return new AbstractDAO<Phone>("phones").get(" and id = " + this.getPhoneId(), Phone.class, null).get();
    }

}
