package vn.edu.hcmuaf.fit.api.specType;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.api.specs.Spec;
import vn.edu.hcmuaf.fit.api.specs.SpecDAO;
import vn.edu.hcmuaf.fit.commnon.Base;

import java.io.Serializable;
import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class SpecType extends Base<SpecType> implements Serializable {
    private String name;

    public List<Spec> _specs() {
        return SpecDAO.getInstance().list(" and spec_typeId=" + this.id, Spec.class, null, null, null, null);
    }


}