package vn.edu.hcmuaf.fit.controller.api.warrantyHistory;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.controller.api.warranties.Warranty;
import vn.edu.hcmuaf.fit.controller.api.warranties.WarrantyDAO;
import vn.edu.hcmuaf.fit.model.common.Base;

import java.io.Serializable;
import java.sql.Timestamp;
@Data
@NoArgsConstructor
@AllArgsConstructor
public class WarrantyHistory extends Base<WarrantyHistory> implements Serializable {
    private Integer warrantyId;
    private Timestamp finished_at;
    private String description;

    public Warranty _warranty(){
        return new WarrantyDAO().get("and id= " +this.warrantyId, Warranty.class, null).get();
    }
}
