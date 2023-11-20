package vn.edu.hcmuaf.fit.api.historyLogin;

import vn.edu.hcmuaf.fit.dao.AbstractDAO;

import java.sql.Timestamp;

public class HistoryDAO extends AbstractDAO<HistoryLogin> {
    public HistoryDAO() {
        super("history_login");
    }
    private static HistoryDAO instance;
    public static HistoryDAO getInstance() {
        if (instance == null) {
            instance = new HistoryDAO();
        }
        return instance;
    }

    public int save(HistoryLogin historyLogin) {
        historyLogin.setCreated_at(new Timestamp(System.currentTimeMillis()));
        return insertWithId("INSERT INTO history_login (user_agent, device, ip, browser,created_at,userId) VALUES (:t.userAgent,:t.device,:t.ip,:t.browser,:t.created_at,:t.userId)", historyLogin);
    }

    public void updateOut(HistoryLogin historyLogin) {
        historyLogin.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        update("update history_login set updated_at=:t.updated_at where id=:t.id", historyLogin);
    }

    public void delete(int id) {

        delete("delete from history_login where id=" + id, null);
    }


    public void deleteAll() {
        delete("delete from history_login", null);
    }
}
