package vn.edu.hcmuaf.fit.api.transport;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class TransportModel {
    private Integer id;
    private String email;
    private String pass;
    private Boolean active;
}
