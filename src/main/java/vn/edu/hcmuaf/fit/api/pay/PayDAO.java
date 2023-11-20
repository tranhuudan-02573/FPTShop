package vn.edu.hcmuaf.fit.api.pay;

import vn.edu.hcmuaf.fit.dao.AbstractDAO;

import java.sql.Timestamp;

public class PayDAO extends AbstractDAO<Pay> {

    public PayDAO() {
        super("pays");
    }

    private static PayDAO instance;

    public static PayDAO getInstance() {
        if (instance == null) {
            instance = new PayDAO();
        }
        return instance;
    }

    public void save(Pay pay) {


        pay.setCreated_at(new Timestamp(System.currentTimeMillis()));
        pay.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        insertWithId(" insert into pays( vnp_TxnRef,vnp_OrderInfo,vnp_Amount,updated_at,created_at,vnp_TransactionNo,vnp_BankTranNo,vnp_BankCode,vnp_PayDate,vnp_TmnCode,vnp_TransactionStatus,status ) values(:t.vnp_TxnRef,:t.vnp_OrderInfo,:t.vnp_Amount,:t.updated_at,:t.created_at,:t.vnp_TransactionNo,:t.vnp_BankTranNo,:t.vnp_BankCode,:t.vnp_PayDate,:t.vnp_TmnCode,:t.vnp_TransactionStatus,:t.status) ", pay);

    }
}
