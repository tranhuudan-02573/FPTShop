package vn.edu.hcmuaf.fit.commnon;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.sql.Timestamp;

@Data
@AllArgsConstructor
@NoArgsConstructor
public abstract class Base<T> {
    protected Integer id;
    protected Timestamp created_at;
    protected Timestamp updated_at;

//    private int page;
//    private int totalPage; //totalPage = totalItem / maxPageItem
//    private int maxPageItem;
//    private int totalItem;
}
