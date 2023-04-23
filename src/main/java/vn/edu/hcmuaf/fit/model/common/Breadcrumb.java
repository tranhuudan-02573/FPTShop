package vn.edu.hcmuaf.fit.model.common;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Breadcrumb {
    private String label;
    private String url;
}
