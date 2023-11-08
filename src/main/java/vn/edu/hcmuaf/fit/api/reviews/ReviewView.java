package vn.edu.hcmuaf.fit.api.reviews;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class ReviewView {
    private String avatar;
    private String name;
    private Integer star;
    private String content;
    private String createdAt;
    private Boolean isBuy;
}
