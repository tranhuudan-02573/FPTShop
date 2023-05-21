package vn.edu.hcmuaf.fit.common;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.until.TranportUntil;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Transport {
    private String id;
    private String created_at;
    private String updated_at;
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

    public String getNameFromDistrict() {
        return TranportUntil.getNameHuyen2(Integer.parseInt(fromDistrictId));
    }

    public String getNameToDistrict() {
        return TranportUntil.getNameHuyen2(Integer.parseInt(toDistrictId));
    }

    public String getNameToWard() {
        return TranportUntil.getNameXa2(Integer.parseInt(toDistrictId), toWardId);
    }

    public String getNameFromWard() {
        return TranportUntil.getNameXa2(Integer.parseInt(fromDistrictId), fromWardId);
    }


    // getters và setters (hoặc sử dụng lombok để tự động tạo)
}
