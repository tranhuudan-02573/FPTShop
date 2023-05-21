package vn.edu.hcmuaf.fit.controller.api.transport;

import vn.edu.hcmuaf.fit.dao.AbstractDAO;

public class TransportDAO extends AbstractDAO<TransportModel> {
    public TransportDAO() {
        super("transports");
    }

    public void changePass(TransportModel t) {
        update("update transports set pass = :t.pass where id =:t.id ", t);
    }
}
