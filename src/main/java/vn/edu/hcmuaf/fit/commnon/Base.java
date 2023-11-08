package vn.edu.hcmuaf.fit.commnon;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.sql.Timestamp;

@Data
@AllArgsConstructor
@NoArgsConstructor
public abstract class Base {
    protected Integer id;
    protected Timestamp created_at;
    protected Timestamp updated_at;
}
