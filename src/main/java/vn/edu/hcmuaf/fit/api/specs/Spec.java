package vn.edu.hcmuaf.fit.api.specs;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.api.phoneSpec.PhoneSpec;
import vn.edu.hcmuaf.fit.api.phoneSpec.PhoneSpecDAO;
import vn.edu.hcmuaf.fit.api.specType.SpecType;
import vn.edu.hcmuaf.fit.api.specType.SpecTypeDAO;
import vn.edu.hcmuaf.fit.commnon.Base;

import java.io.Serializable;
import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Spec extends Base<Spec> implements Serializable {
    private String name;
    private Integer spec_typeId;

    public SpecType _specType() {
        return SpecTypeDAO.getInstance().get(" and id=" + this.spec_typeId, SpecType.class, null).get();
    }



    public List<PhoneSpec> _phones() {
        return PhoneSpecDAO.getInstance().list(" and specId =" + this.id, PhoneSpec.class, null, null,null, null);
    }


}