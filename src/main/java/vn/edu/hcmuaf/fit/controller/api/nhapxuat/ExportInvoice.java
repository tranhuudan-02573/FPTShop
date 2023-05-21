package vn.edu.hcmuaf.fit.controller.api.nhapxuat;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.controller.api.agency.Agency;
import vn.edu.hcmuaf.fit.controller.api.agency.AgencyDAO;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;
import vn.edu.hcmuaf.fit.model.common.Base;
import vn.edu.hcmuaf.fit.controller.api.users.User;

import java.io.Serializable;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ExportInvoice extends Base<ExportInvoice> implements Serializable {
    private Integer agencyId;
    private Integer total;
    private Integer userId;
    private Integer price;


    public User getUser() {
        return _user();
    }

    public Agency _agency() {
        return new AgencyDAO().get(" and id =" + this.agencyId, Agency.class, null).get();
    }

    public User _user() {
        return new UserDAO().get("and id =" + this.userId, User.class, null).get();
    }
}
