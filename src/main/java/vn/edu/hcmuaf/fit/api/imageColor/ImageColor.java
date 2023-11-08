package vn.edu.hcmuaf.fit.api.imageColor;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.api.phoneColor.PhoneColorDAO;
import vn.edu.hcmuaf.fit.commnon.Base;
import vn.edu.hcmuaf.fit.api.phoneColor.PhoneColor;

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
