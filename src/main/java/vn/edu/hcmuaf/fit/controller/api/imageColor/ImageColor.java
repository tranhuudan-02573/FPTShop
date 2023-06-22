package vn.edu.hcmuaf.fit.controller.api.imageColor;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.controller.api.phoneColor.PhoneColorDAO;
import vn.edu.hcmuaf.fit.model.common.Base;
import vn.edu.hcmuaf.fit.controller.api.phoneColor.PhoneColor;

import java.io.Serializable;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ImageColor extends Base<ImageColor> implements Serializable {
    private Integer phone_colorId;
    private String link;
    private String name;


    public PhoneColor _phoneColor() {
        return new PhoneColorDAO().get("and id =" + this.phone_colorId, PhoneColor.class, null).get();
    }

}
