package vn.edu.hcmuaf.fit.controller.api.nhapxuat.chitietnhap;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.controller.api.caps.Cap;
import vn.edu.hcmuaf.fit.controller.api.caps.CapDAO;
import vn.edu.hcmuaf.fit.controller.api.nhapxuat.ImportInvoice;
import vn.edu.hcmuaf.fit.controller.api.nhapxuat.ImportInvoiceDAO;
import vn.edu.hcmuaf.fit.controller.api.phoneColor.PhoneColor;
import vn.edu.hcmuaf.fit.controller.api.phones.Phone;
import vn.edu.hcmuaf.fit.controller.api.phones.PhoneDAO;
import vn.edu.hcmuaf.fit.model.common.Base;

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



    public ImportInvoice _importInvoice() {
        return new ImportInvoiceDAO().get("and id= " + this.import_invoiceId, ImportInvoice.class, null).get();
    }


    public Phone _phone() {
        return new PhoneDAO().get("and id =" + this.phoneId, Phone.class, null).get();
    }


    public Cap _cap() {
        return new CapDAO().get(" and id=" + this.capId, Cap.class, null).get();
    }

}
