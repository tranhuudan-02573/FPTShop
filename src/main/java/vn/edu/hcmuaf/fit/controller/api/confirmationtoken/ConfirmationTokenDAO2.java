package vn.edu.hcmuaf.fit.controller.api.confirmationtoken;

import vn.edu.hcmuaf.fit.dao.AbstractDAO;

public class ConfirmationTokenDAO2 extends AbstractDAO<ConfirmationToken2> {
    public ConfirmationTokenDAO2() {
        super("confirmationtoken2");
    }

    public int save(ConfirmationToken2 confirmationToken) {
        return insertWithId("INSERT INTO confirmationtoken2(token,created_at,orderId) VALUES(:t.token,CURRENT_TIMESTAMP,:t.orderId)", confirmationToken);

    }


    public void active(String key, String action) {
        update(" update confirmationtoken2 set confirmed_at = CURRENT_TIMESTAMP,method='" + action + "'  where token ='" + key + "'", null);
    }


}
