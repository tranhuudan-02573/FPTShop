package vn.edu.hcmuaf.fit.api.endows;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.api.phoneEndow.PhoneEndow;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.commnon.Base;

import java.io.Serializable;
import java.sql.Timestamp;
import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Endow extends Base<Endow> implements Serializable {

    private String name;
    private Timestamp end_at;
    private Timestamp start_at;

    public List<PhoneEndow> _phones() {
        return new AbstractDAO<PhoneEndow>("phone_promot").list(" and promotId =" + this.id, PhoneEndow.class, null, null, null, null);
    }


}
