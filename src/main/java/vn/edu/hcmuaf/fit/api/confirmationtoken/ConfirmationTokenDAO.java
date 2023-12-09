package vn.edu.hcmuaf.fit.api.confirmationtoken;

import org.joda.time.DateTime;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;

import java.sql.Timestamp;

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
        Timestamp timestamp = new Timestamp(System.currentTimeMillis());

        DateTime dateTime = new DateTime(timestamp);

        DateTime newDateTime = dateTime.plusMinutes(15);

        Timestamp newTimestamp = new Timestamp(newDateTime.getMillis());
        confirmationToken.setCreated_at(timestamp);
        confirmationToken.setExpired_at(newTimestamp);
        return insertWithId("insert into confirmationtoken(token,created_at,expired_at,userId,method) VALUES(:t.token,:t.created_at,:t.expired_at,:t.userId,:t.method)", confirmationToken);

    }


    public void save2(ConfirmationToken confirmationToken) {
        Timestamp timestamp = new Timestamp(System.currentTimeMillis());

        confirmationToken.setCreated_at(timestamp);

        insertWithId("INSERT INTO confirmationtoken(token,created_at,orderId) VALUES(:t.token,:t.created_at,:t.orderId)", confirmationToken);

    }


    public void active(String key) {
        Timestamp timestamp = new Timestamp(System.currentTimeMillis());


        update(" update confirmationtoken set confirmed_at ='" + timestamp + "' where token ='" + key + "'", null);
    }

    public void active2(String key, String action) {
        Timestamp timestamp = new Timestamp(System.currentTimeMillis());

        update(" update confirmationtoken set confirmed_at = '" + timestamp + "',method='" + action + "'  where token ='" + key + "'", null);
    }

    public void deleteLog(int id) {
        delete("DELETE FROM confirmationtoken  WHERE id=" + id, null);
    }

    public void deleteAll() {
        delete("DELETE FROM confirmationtoken", null);
    }
}
