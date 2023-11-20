package vn.edu.hcmuaf.fit.helper.cer;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class MyPairKey {
    private String privateKey;
    private String publicKey;
    private String info;

}
