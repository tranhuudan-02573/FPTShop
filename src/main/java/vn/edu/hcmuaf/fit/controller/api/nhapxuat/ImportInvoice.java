package vn.edu.hcmuaf.fit.controller.api.nhapxuat;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.controller.api.agency.Agency;
import vn.edu.hcmuaf.fit.controller.api.agency.AgencyDAO;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;
import vn.edu.hcmuaf.fit.controller.api.vendor.VendorDAO;
import vn.edu.hcmuaf.fit.controller.api.vendor.Vendor;
import vn.edu.hcmuaf.fit.model.common.Base;

import java.io.Serializable;
import java.sql.Timestamp;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ImportInvoice extends Base<ImportInvoice> implements Serializable {
    private Integer agencyId;
    private Integer total;
    private Integer userId;
    private Integer price;
    private Integer vendorId;
    private Timestamp started_at;


    public Agency _agency() {
        return new AgencyDAO().get(" and id =" + this.agencyId, Agency.class, null).get();
    }

    public User _user() {
        return new UserDAO().get(" and id =" + this.userId, User.class, null).get();
    }


    public Vendor _vendor() {
        return new VendorDAO().get("and id =" + this.vendorId, Vendor.class, null).get();
    }
}
