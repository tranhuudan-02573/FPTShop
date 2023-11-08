package vn.edu.hcmuaf.fit.commnon;


import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Response {
    private String type;
    private String message;
    private Integer status;
    private Object data;
    private String url;


    public Response(String type, String message, Integer status, String url) {
        this.type = type;
        this.message = message;
        this.status = status;
        this.url = url;
    }

}
