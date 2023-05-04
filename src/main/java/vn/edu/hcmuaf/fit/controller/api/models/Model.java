package vn.edu.hcmuaf.fit.controller.api.models;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.controller.api.brands.Brand;
import vn.edu.hcmuaf.fit.controller.api.phones.Phone;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.model.common.Base;

import java.io.Serializable;
import java.util.List;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class Model extends Base<Model> implements Serializable {
    private String name;
    private String img;
    private Integer brandId;
    private Brand brand;

    public Brand getBrand() {
        return _brand();
    }

    public Brand _brand() {
        return new AbstractDAO<Brand>("brands").get(" and id = " + this.brandId, Brand.class, null).orElse(null);
    }

    public String _minPrice() {
        return new AbstractDAO<Phone>("phones").getCustom(" min(priceOr)", " and modelId =" + this.id);
    }

    public List<Phone> _phones() {
        return new AbstractDAO<Phone>("phones").list(" and modelId = " + this.id, Phone.class, null, null, null, null);
    }

}
