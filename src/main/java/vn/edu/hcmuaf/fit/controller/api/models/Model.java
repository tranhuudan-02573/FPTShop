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
import java.util.Objects;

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

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        if (!super.equals(o)) return false;
        Model model = (Model) o;
        return Objects.equals(name, model.name) && Objects.equals(brandId, model.brandId);
    }

    @Override
    public int hashCode() {
        return Objects.hash(super.hashCode(), name, brandId);
    }
}
