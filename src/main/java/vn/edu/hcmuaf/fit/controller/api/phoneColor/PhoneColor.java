package vn.edu.hcmuaf.fit.controller.api.phoneColor;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.controller.api.colors.Color;
import vn.edu.hcmuaf.fit.controller.api.imageColor.ImageColor;
import vn.edu.hcmuaf.fit.controller.api.imageColor.ImageColorDAO;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.model.common.Base;
import vn.edu.hcmuaf.fit.controller.api.phones.Phone;

import java.io.Serializable;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class PhoneColor extends Base<PhoneColor> implements Serializable {

    private Integer phoneId;

    private Integer colorId;


    public Color _color() {
        return new AbstractDAO<Color>("colors").get(" and id = " + this.getColorId(), Color.class, null).get();
    }

    public String getImg() {

        return new ImageColorDAO().list(" and phone_colorId = " + this.getId(), ImageColor.class, null, null, null, null).get(0).getLink();
    }

    public Phone _phone() {
        return new AbstractDAO<Phone>("phones").get(" and id = " + this.getPhoneId(), Phone.class, null).get();
    }
}
