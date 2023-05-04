package vn.edu.hcmuaf.fit.model;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.controller.api.caps.CapDAO;
import vn.edu.hcmuaf.fit.controller.api.colors.ColorDAO;
import vn.edu.hcmuaf.fit.dao.impl.*;
import vn.edu.hcmuaf.fit.model.common.Base;
import vn.edu.hcmuaf.fit.controller.api.caps.Cap;
import vn.edu.hcmuaf.fit.controller.api.colors.Color;
import vn.edu.hcmuaf.fit.controller.api.phones.Phone;
import vn.edu.hcmuaf.fit.controller.api.phoneColor.PhoneColor;
import vn.edu.hcmuaf.fit.controller.api.phones.PhoneDAO;

import java.io.Serializable;
import java.sql.Timestamp;

@Data
@NoArgsConstructor
@AllArgsConstructor

public class ImportInvoiceDetail extends Base<ImportInvoiceDetail> implements Serializable {
    private Integer import_invoiceId;
    private Integer total;
    private Integer price;
    private Timestamp date_of;
    private PhoneColor phoneColor;
    private Integer phoneId;
    private Integer capId;
    private Integer colorId;

    private Phone phone;
    private Cap cap;
    private Color color;

    public Phone getPhone() {
        return _phone();
    }

    public Cap getCap() {
        return _cap();
    }

    public Color getColor() {
        return _color();
    }


    public ImportInvoice _importInvoice() {
        return new ImportInvoiceDAO().get("and id= " + this.import_invoiceId, ImportInvoice.class, null).get();
    }


    public Phone _phone() {
        return new PhoneDAO().get("and id =" + this.phoneId, Phone.class, null).get();
    }

    public Color _color() {
        return new ColorDAO().get(" and id = " + this.colorId, Color.class, null).get();
    }

    public Cap _cap() {
        return new CapDAO().get(" and id=" + this.capId, Cap.class, null).get();
    }

}
