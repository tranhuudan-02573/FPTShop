package vn.edu.hcmuaf.fit.api.cer;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.commnon.Base;

import java.io.InputStream;
import java.io.Serializable;
import java.sql.Timestamp;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class Certificate extends Base<Certificate> implements Serializable {
    private Integer userId;
    private Timestamp startDate;
    private Timestamp endDate;
    private InputStream data;
    private String status;
    private InputStream publicKey;


}
