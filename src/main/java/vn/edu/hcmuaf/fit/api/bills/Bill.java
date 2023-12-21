package vn.edu.hcmuaf.fit.api.bills;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.commnon.Base;

import java.io.InputStream;
import java.io.Serializable;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class Bill extends Base<Bill> implements Serializable {
    private Integer userId;
    private transient InputStream data;
    private long timestamp;
    private transient InputStream dataSign;
    private String status;

}
