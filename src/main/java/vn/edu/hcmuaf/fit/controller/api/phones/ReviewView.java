package vn.edu.hcmuaf.fit.controller.api.phones;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class ReviewView {
    private Integer total;
    private Double avg;
    private Integer totalStar;
    private Double avgStar;
}
