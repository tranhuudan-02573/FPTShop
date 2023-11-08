package vn.edu.hcmuaf.fit.api.specType;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.commnon.Base;
import vn.edu.hcmuaf.fit.api.specs.Spec;

import java.io.Serializable;
import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class SpecType extends Base<SpecType> implements Serializable {
    private String name;

    public List<Spec> _specs() {
        return new AbstractDAO<Spec>("specs").list(" and spec_typeId=" + this.id, Spec.class, null, null, null, null);
    }


}