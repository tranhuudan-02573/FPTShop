package vn.edu.hcmuaf.fit.api.phoneColor;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.api.colors.Color;
import vn.edu.hcmuaf.fit.api.colors.ColorDAO;
import vn.edu.hcmuaf.fit.api.imageColor.ImageColor;
import vn.edu.hcmuaf.fit.api.imageColor.ImageColorDAO;
import vn.edu.hcmuaf.fit.api.phones.Phone;
import vn.edu.hcmuaf.fit.api.phones.PhoneDAO;
import vn.edu.hcmuaf.fit.commnon.Base;

import java.io.Serializable;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class PhoneColor extends Base<PhoneColor> implements Serializable {

    private Integer phoneId;

    private Integer colorId;


    public Color _color() {
        return ColorDAO.getInstance()
                .get(" and id = " + this.getColorId(), Color.class, null).get();
    }

    public String getImage() {

        return   ImageColorDAO.getInstance().get(" and phone_colorId = " + this.getId(), ImageColor.class, null).get().getLink();
    }

    public Phone _phone() {
        return PhoneDAO.getInstance()
                .get(" and id = " + this.getPhoneId(), Phone.class, null).get();
    }
}
