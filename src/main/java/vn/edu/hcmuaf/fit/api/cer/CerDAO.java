package vn.edu.hcmuaf.fit.api.cer;

import vn.edu.hcmuaf.fit.dao.AbstractDAO;

import java.util.List;

public class CerDAO extends AbstractDAO<Certificate> {
    public CerDAO() {
        super("certificates");
    }

    private static CerDAO instance;

    public static CerDAO getInstance() {
        if (instance == null) {
            instance = new CerDAO();
        }
        return instance;
    }

    public List<Certificate> getCertificateByStatus(Integer id, String status) {
        return list1(" * ", " and  user_id = " + id + " and status = '" + status + "'", Certificate.class);
    }

    public void create(Certificate myCertificate) {
        insert("insert into certificates (user_id,startDate,endDate,data,status) values ( :t.userId,:t.startDate,:t.endDate,:t.data,:t.status)", myCertificate);
    }

}
