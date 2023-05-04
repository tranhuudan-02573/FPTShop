package vn.edu.hcmuaf.fit.controller.api.confirmationtoken;

import vn.edu.hcmuaf.fit.dao.AbstractDAO;

public class ConfirmationTokenDAO extends AbstractDAO<ConfirmationToken> {
    public ConfirmationTokenDAO() {
        super("confirmationtoken");
    }

    public int save(String key) {
        return insertWithId("INSERT INTO confirmationtoken(token,created_at,expired_at) VALUES('" + key + "',CURRENT_TIMESTAMP,CURRENT_TIMESTAMP + INTERVAL 15 MINUTE)", null);

    }


    public void active(String key) {
        update(" update confirmationtoken set confirmed_at = CURRENT_TIMESTAMP where token ='" + key + "'", null);
    }


}
