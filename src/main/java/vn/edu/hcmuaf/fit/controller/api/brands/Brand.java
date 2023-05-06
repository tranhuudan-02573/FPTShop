package vn.edu.hcmuaf.fit.controller.api.brands;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.controller.api.phones.PhoneDAO;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.model.common.Base;
import vn.edu.hcmuaf.fit.controller.api.models.Model;
import vn.edu.hcmuaf.fit.controller.api.phones.Phone;

import java.io.Serializable;
import java.util.List;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class Brand extends Base<Brand> implements Serializable {
    private String name;
    private String logo;
    private String country;

    public List<Model> _models() {
        return new AbstractDAO<Model>("models").list(" and brandId =" + this.id, Model.class, null, null, null, null);
    }


    public List<Phone> _phones() {
        return new PhoneDAO().list(" and brandId=" + this.id, Phone.class, null, null, null, null);
    }


}
