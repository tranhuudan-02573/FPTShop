package vn.edu.hcmuaf.fit.model;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.dao.impl.PhoneColorDAO;
import vn.edu.hcmuaf.fit.model.common.Base;
import vn.edu.hcmuaf.fit.model.phone.PhoneColor;

import java.io.Serializable;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ImageColor extends Base<ImageColor> implements Serializable {
    private Integer phone_colorId;
    private String link;
    private PhoneColor phoneColor;

    public PhoneColor getPhoneColor() {
        return _phoneColor();
    }

    public PhoneColor _phoneColor() {
        return new PhoneColorDAO().get("and id =" + this.phone_colorId, PhoneColor.class, null).get();
    }

}
