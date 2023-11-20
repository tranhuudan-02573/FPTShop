package vn.edu.hcmuaf.fit.api.confirmationtoken;

import vn.edu.hcmuaf.fit.dao.AbstractDAO;

public class ConfirmationTokenDAO extends AbstractDAO<ConfirmationToken> {
    public ConfirmationTokenDAO() {
        super("confirmationtoken");
    }
    private static ConfirmationTokenDAO instance;
    public static ConfirmationTokenDAO getInstance() {
        if (instance == null) {
            instance = new ConfirmationTokenDAO();
        }
        return instance;
    }
    public int save(ConfirmationToken confirmationToken) {
        return insertWithId("INSERT INTO confirmationtoken(token,created_at,expired_at,userId,method) VALUES(:t.token,CURRENT_TIMESTAMP,CURRENT_TIMESTAMP + INTERVAL 15 MINUTE,:t.userId,:t.method)", confirmationToken);

    }

    public void save2(ConfirmationToken confirmationToken) {
        insertWithId("INSERT INTO confirmationtoken(token,created_at,orderId) VALUES(:t.token,CURRENT_TIMESTAMP,:t.orderId)", confirmationToken);

    }

    public void active(String key) {
        update(" update confirmationtoken set confirmed_at = CURRENT_TIMESTAMP where token ='" + key + "'", null);
    }

    public void active2(String key, String action) {
        update(" update confirmationtoken set confirmed_at = CURRENT_TIMESTAMP,method='" + action + "'  where token ='" + key + "'", null);
    }

    public void deleteLog(int id) {
        delete("DELETE FROM confirmationtoken  WHERE id=" + id, null);
    }

    public void deleteAll() {
        delete("DELETE FROM confirmationtoken", null);
    }
}
