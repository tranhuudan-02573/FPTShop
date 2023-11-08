package vn.edu.hcmuaf.fit.api.transport;

import vn.edu.hcmuaf.fit.dao.AbstractDAO;

public class TransportDAO extends AbstractDAO<TransportModel> {
    public TransportDAO() {
        super("transports");
    }

    public void changePass(TransportModel t) {
        update("update transports set pass = :t.pass where id =:t.id ", t);
    }

    public void updateActive(int t) {
        update("update transports set active = false ", null);
        update("update transports set active = true where id =" + t, null);
    }

    public void save(TransportModel t) {

        insert("insert into transports (email,pass,active) values (:t.email,:t.pass,:t.active)", t);

    }
}
