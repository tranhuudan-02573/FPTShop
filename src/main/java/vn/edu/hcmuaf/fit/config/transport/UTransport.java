package vn.edu.hcmuaf.fit.config.transport;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.sql.Timestamp;

@Data
@AllArgsConstructor
@NoArgsConstructor
@JsonIgnoreProperties(ignoreUnknown = true)
public class UTransport  {
    private String id;
    private Timestamp created_at;
    private Timestamp updated_at;
    private String name;
    private String email;
    @JsonProperty("email_verified_at")
    private String emailVerifiedAt;

}
