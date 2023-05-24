package vn.edu.hcmuaf.fit.controller.api.nhapxuat.chitietxuat;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.controller.api.caps.Cap;
import vn.edu.hcmuaf.fit.controller.api.caps.CapDAO;
import vn.edu.hcmuaf.fit.controller.api.nhapxuat.ExportInvoice;
import vn.edu.hcmuaf.fit.controller.api.nhapxuat.ExportInvoiceDAO;
import vn.edu.hcmuaf.fit.controller.api.phones.Phone;
import vn.edu.hcmuaf.fit.controller.api.phones.PhoneDAO;
import vn.edu.hcmuaf.fit.model.common.Base;

import java.io.Serializable;
import java.sql.Timestamp;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ExportInvoiceDetail extends Base<ExportInvoiceDetail> implements Serializable {
    private Integer export_invoiceId;
    private Integer total;
    private Integer price;
    private Timestamp expiration_date;
    private Integer phoneId;
    private Integer capId;


    public ExportInvoice _exportInvoice() {
        return new ExportInvoiceDAO().get("and id = " + this.export_invoiceId, ExportInvoice.class, null).get();
    }

    public Phone _phone() {
        return new PhoneDAO().get("and id =" + this.phoneId, Phone.class, null).get();
    }


    public Cap _cap() {
        return new CapDAO().get(" and id=" + this.capId, Cap.class, null).get();
    }
}
