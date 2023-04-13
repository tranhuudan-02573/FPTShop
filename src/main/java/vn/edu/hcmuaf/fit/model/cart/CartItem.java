package vn.edu.hcmuaf.fit.model.cart;

import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.dao.impl.CapDAO;
import vn.edu.hcmuaf.fit.dao.impl.PhoneDAO;
import vn.edu.hcmuaf.fit.model.common.Base;
import vn.edu.hcmuaf.fit.model.phone.Cap;
import vn.edu.hcmuaf.fit.model.phone.Color;
import vn.edu.hcmuaf.fit.model.phone.Phone;

@Data
@NoArgsConstructor
public class CartItem extends Base<CartItem> {
    private Integer phoneId;
    private Integer colorId;
    private Integer quantity;
    private Boolean isSave;
    private Integer userId;
    private Integer capId;


    public Cap getCap() {
        return _cap();
    }

    public CartItem(int phoneId, int colorId, boolean isSave, int capId) {
        this.phoneId = phoneId;
        this.colorId = colorId;
        this.isSave = isSave;
        this.capId = capId;
    }


    public int price() {
        return new PhoneDAO().get(" and id=" + this.phoneId, Phone.class, null).get().getPriceSale();
    }

    public String buidName() {

        StringBuilder sb = new StringBuilder();

        sb.append(this.phoneId);
        sb.append("-");
        sb.append(this.colorId);
        sb.append("-");
        sb.append(this.capId);
        sb.append("-");
        sb.append(this.isSave);
        sb.append("-");


        return sb.toString();


    }

    public String buildName2(){
        return this._phone().getName()+"-"+_cap().getName()+"-"+_cap().getUnit();
    }

    public boolean getSave() {
        return isSave;
    }

    public String getName() {
        return this._phone().getName().trim() + "-" + this._cap().getName().trim() + "-" + this.colorId;
    }

    public Cap _cap() {
        return new CapDAO().get(" and id=" + this.capId, Cap.class, null).get();
    }


    public CartItem(int phoneId, int colorId, int num, Integer price, boolean isSave, int capId) {
        this.phoneId = phoneId;
        this.colorId = colorId;
        this.quantity = num;
        this.isSave = isSave;
        this.capId = capId;
    }


    public Color _color() {
        return new AbstractDAO<Color>("colors").get(" and id = " + this.colorId, Color.class, null).get();
    }

    public Phone _phone() {
        return new AbstractDAO<Phone>("phones").get(" and id =" + this.phoneId, Phone.class, null).get();
    }


}
