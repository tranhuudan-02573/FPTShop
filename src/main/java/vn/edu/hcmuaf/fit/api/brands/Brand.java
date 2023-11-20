package vn.edu.hcmuaf.fit.api.brands;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.api.models.Model;
import vn.edu.hcmuaf.fit.api.models.ModelDAO;
import vn.edu.hcmuaf.fit.api.phones.Phone;
import vn.edu.hcmuaf.fit.api.phones.PhoneDAO;
import vn.edu.hcmuaf.fit.commnon.Base;

import java.io.Serializable;
import java.util.List;
import java.util.Objects;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class Brand extends Base<Brand> implements Serializable {
    private String name;
    private String logo;
    private String country;

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        if (!super.equals(o)) return false;
        Brand brand = (Brand) o;
        return Objects.equals(name, brand.name);
    }

    @Override
    public int hashCode() {
        return Objects.hash(super.hashCode(), name);
    }

    public List<Model> _models() {
        return ModelDAO.getInstance()
                .list(" and brandId =" + this.id, Model.class, null, null, null, null);
    }


    public List<Phone> _phones() {
        return new PhoneDAO().list(" and enable is true and (isDelete is false or isDelete is not null) and brandId=" + this.id, Phone.class, null, null, null, null);
    }


}
