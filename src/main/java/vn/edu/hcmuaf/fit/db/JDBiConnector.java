package vn.edu.hcmuaf.fit.db;

import org.apache.commons.dbcp.BasicDataSource;
import org.jdbi.v3.core.Jdbi;
import org.jdbi.v3.sqlobject.SqlObjectPlugin;

import java.sql.Connection;
import java.sql.SQLException;

public class JDBiConnector {
    private static Jdbi jdbi;

    private JDBiConnector() {

    }

    public static Jdbi get() {
        if (jdbi == null) create();
        jdbi.installPlugin(new SqlObjectPlugin());
        return jdbi;
    }

    public static void create() {
        try {

            BasicDataSource ds = new BasicDataSource();
            ds.setDriverClassName("com.mysql.cj.jdbc.Driver");
            ds.setPassword("");
            ds.setUsername("root");
            ds.setMaxIdle(2);
            ds.setMinIdle(2);
            ds.setUrl("jdbc:mysql://localhost:3306/shop_phone");
            Connection cn = ds.getConnection();
            jdbi = Jdbi.create(cn);
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    public static void main(String[] args) {
//        List<String> COLORS_VIETNAM = Arrays.asList(
//                "Đỏ",
//                "Xanh lá cây",
//                "Xanh dương",
//                "Vàng",
//                "Cam",
//                "Tím",
//                "Hồng",
//                "Trắng",
//                "Đen",
//                "Nâu"
//        );
//


//        System.out.println(faker.name().nameWithMiddle());

////        Locale.setDefault(new Locale("vi_VN"));
//        Jdbi jdbi = JDBiConnector.get();
////        ColorDAO colorDAO = jdbi.onDemand(ColorDAO.class);
//
//        for (int i = 0; i < COLORS_VIETNAM.size(); i++) {
//            Color c = new Color();
//            c.setName(COLORS_VIETNAM.get(i));
//            new ColorDAO().insertColor(c);
//        }
    }
}
