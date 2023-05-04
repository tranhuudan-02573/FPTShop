package vn.edu.hcmuaf.fit.controller.api.specs;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.model.common.Base;
import vn.edu.hcmuaf.fit.controller.api.specType.SpecType;
import vn.edu.hcmuaf.fit.controller.api.phoneSpec.PhoneSpec;

import java.io.Serializable;
import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Spec extends Base<Spec> implements Serializable {
    private String name;
    private Integer spec_typeId;

    public SpecType _specType() {
        return new AbstractDAO<SpecType>("spec_types").get(" and id=" + this.spec_typeId, SpecType.class, null).get();
    }



    public List<PhoneSpec> _phones() {
        return new AbstractDAO<PhoneSpec>("phone_spec").list(" and specId =" + this.id, PhoneSpec.class, null, null,null, null);
    }


}