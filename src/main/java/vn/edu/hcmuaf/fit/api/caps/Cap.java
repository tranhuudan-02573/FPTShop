package vn.edu.hcmuaf.fit.api.caps;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.api.phoneCap.PhoneCap;
import vn.edu.hcmuaf.fit.api.phoneCap.PhoneCapDAO;
import vn.edu.hcmuaf.fit.commnon.Base;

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
        return PhoneCapDAO.getInstance().list(" and capId=" + this.id, PhoneCap.class, null, null, null, null);
    }


}
