package vn.edu.hcmuaf.fit.api.nhapxuat.chitietxuat;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.api.caps.Cap;
import vn.edu.hcmuaf.fit.api.caps.CapDAO;
import vn.edu.hcmuaf.fit.api.nhapxuat.ExportInvoice;
import vn.edu.hcmuaf.fit.api.nhapxuat.ExportInvoiceDAO;
import vn.edu.hcmuaf.fit.api.phones.Phone;
import vn.edu.hcmuaf.fit.api.phones.PhoneDAO;
import vn.edu.hcmuaf.fit.commnon.Base;

import java.io.Serializable;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ExportInvoiceDetail extends Base<ExportInvoiceDetail> implements Serializable {
    private Integer export_invoiceId;
    private Integer total;
    private Integer price;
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
