
package vn.edu.hcmuaf.fit.commnon;

import lombok.AllArgsConstructor;
import lombok.Data;

import java.util.ArrayList;
import java.util.List;

@Data
@AllArgsConstructor

public class Pagination<T> {

    private List<T> data;
    private int currentPage;
    private int pageSize;
    private int totalPage;

    public Pagination() {
        this.data = new ArrayList<>();
    }

}
