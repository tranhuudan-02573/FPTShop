package vn.edu.hcmuaf.fit.commnon;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import vn.edu.hcmuaf.fit.db.JDBiConnector;

import java.lang.reflect.Modifier;
import java.util.List;
import java.util.stream.Collectors;

public class DataTable<T extends Item> {
    int draw = 1;
    int recordsTotal = 0;
    int recordsFiltered = 0;
    List<T> data;
    private static Gson GSON = new GsonBuilder()
            .excludeFieldsWithModifiers(Modifier.FINAL, Modifier.TRANSIENT, Modifier.STATIC)
            .serializeNulls()
            .create();
    String table;
    private long start;
    private int length;

    public DataTable() {
    }

    public static <T extends Item> DataTable<T> create() {
        return new DataTable<>();
    }

    public DataTable<T> table(String name, int draw, long start, int length) {
        this.table = name;
        this.start = start;
        this.length = length;
        this.draw = draw;
        return this;
    }

    public String build(Class<T> type) {
        String sql = "SELECT * FROM " + table + " LIMIT " + start + "," + length + "";
        List<T> ts = JDBiConnector.get().withHandle(h -> {
            return h.createQuery(sql).mapToBean(type).stream().collect(Collectors.toList());
        });
        this.recordsTotal = JDBiConnector.get().withHandle(h ->
                h.createQuery("SELECT COUNT(id) FROM " + table + "").mapTo(Integer.class).first()
        );

        this.data = (List<T>) ts;
        this.recordsFiltered = ts.size();
        DataTableOut<T> out = new DataTableOut<T>(this.draw + 1, recordsTotal, recordsTotal, ts);
        System.out.println(out);
        return GSON.toJson(out);
    }

    @Override
    public String toString() {
        return "DataTable{" +
                "draw=" + draw +
                ", recordsTotal=" + recordsTotal +
                ", recordsFiltered=" + recordsFiltered +
                ", data=" + data +
                ", table='" + table + '\'' +
                '}';
    }


}
