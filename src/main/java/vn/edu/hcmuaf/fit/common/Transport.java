package vn.edu.hcmuaf.fit.common;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.sql.Timestamp;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Transport  {
    private String id;
    private Timestamp created_at;
    private Timestamp updated_at;
    private String email;
    private String fromDistrictId;
    private String fromWardId;
    private String toDistrictId;
    private String toWardId;
    private int height;
    private int length;
    private int width;
    private int weight;
    private int fee;
    private String leadTime;
    private int active;

    // getters và setters (hoặc sử dụng lombok để tự động tạo)
}
