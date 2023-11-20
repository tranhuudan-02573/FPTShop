package vn.edu.hcmuaf.fit.api.models;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.api.brands.Brand;
import vn.edu.hcmuaf.fit.api.brands.BrandDAO;
import vn.edu.hcmuaf.fit.api.phoneCap.PhoneCapDAO;
import vn.edu.hcmuaf.fit.api.phones.Phone;
import vn.edu.hcmuaf.fit.api.phones.PhoneDAO;
import vn.edu.hcmuaf.fit.commnon.Base;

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


    public Brand _brand() {
        return BrandDAO.getInstance()
                .get(" and id = " + this.brandId, Brand.class, null).orElse(null);
    }

    public String _minPrice() {
        return new PhoneCapDAO().getCustom2(" min(phone_cap.priceOr)", " and phones.enable is true and phones.isDelete is false and phones.modelId = " + this.id, " left join phones on phones.id = phone_cap.phoneId ");
    }

    public List<Phone> _phones() {
        return PhoneDAO.getInstance()
                .list(" and phone_cap.priceOr is not null and enable is true and (isDelete is false or isDelete is not null) and modelId = " + this.id, Phone.class, null, null, null, null);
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
