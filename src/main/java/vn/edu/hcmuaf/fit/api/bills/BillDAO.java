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

    public int save(Bill bill) {
        bill.setCreated_at(
                new java.sql.Timestamp(System.currentTimeMillis()));
        bill.setUpdated_at(
                new java.sql.Timestamp(System.currentTimeMillis()));
        return insertWithId("insert into bills (data, timestamp, created_at, updated_at,status,userId,hash) values (:t.data, :t.timestamp, :t.created_at,:t.updated_at,:t.status,:t.userId,:t.hash)", bill);
    }
}
