package vn.edu.hcmuaf.fit.controller.api.caps;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.model.common.Base;
import vn.edu.hcmuaf.fit.controller.api.phoneCap.PhoneCap;

import java.util.List;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class Cap extends Base<Cap> {
    private String unit;
    private Integer cap;


    public String getName() {
        return this.cap + " " + this.unit;
    }

    public List<PhoneCap> _phones() {
        return new AbstractDAO<PhoneCap>("phone_cap").list(" and capId=" + this.id, PhoneCap.class, null, null, null, null);
    }


}
