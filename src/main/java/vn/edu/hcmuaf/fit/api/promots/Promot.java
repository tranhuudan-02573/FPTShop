package vn.edu.hcmuaf.fit.api.promots;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.commnon.Base;

import java.io.Serializable;
import java.sql.Timestamp;
import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Promot extends Base<Promot> implements Serializable {

    private String name;
    private Timestamp end_at;
    private Timestamp start_at;

    public List<Promot> _phones() {
        return new AbstractDAO<Promot>("phone_promot").list(" and promotId =" + this.id, Promot.class, null, null, null, null);
    }


}
