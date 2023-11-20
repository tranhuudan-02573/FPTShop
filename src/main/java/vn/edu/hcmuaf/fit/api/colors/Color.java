package vn.edu.hcmuaf.fit.api.colors;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.api.phoneColor.PhoneColor;
import vn.edu.hcmuaf.fit.api.phoneColor.PhoneColorDAO;
import vn.edu.hcmuaf.fit.commnon.Base;

import java.io.Serializable;
import java.util.List;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class Color extends Base<Color> implements Serializable {

    private String name;

    public List<PhoneColor> _phones() {
        return PhoneColorDAO.getInstance()
                .list(" and colorId =" + this.id, PhoneColor.class, null, null, null, null);
    }


}
