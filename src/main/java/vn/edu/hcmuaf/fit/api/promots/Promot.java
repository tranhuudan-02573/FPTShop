package vn.edu.hcmuaf.fit.api.promots;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.commnon.Base;

import java.io.Serializable;
import java.sql.Timestamp;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Promot extends Base<Promot> implements Serializable {

    private String name;
    private Timestamp end_at;
    private Timestamp start_at;


}
