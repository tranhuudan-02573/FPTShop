package vn.edu.hcmuaf.fit.api.bills;

import vn.edu.hcmuaf.fit.dao.AbstractDAO;

public class BillDAO extends AbstractDAO<Bill> {
    public BillDAO() {
        super("bills");
    }

    private static BillDAO instance;

    public static BillDAO getInstance() {
        if (instance == null) {
            instance = new BillDAO();
        }
        return instance;
    }

    public void save(Bill bill) {
        bill.setCreated_at(
                new java.sql.Timestamp(System.currentTimeMillis()));
        bill.setUpdated_at(
                new java.sql.Timestamp(System.currentTimeMillis()));
        insertWithId("insert into bills (data, user_id, created_date, modified_date) values (:t.data, :t.userId, :t.created_at,:t.updated_at)", bill);
    }
}
