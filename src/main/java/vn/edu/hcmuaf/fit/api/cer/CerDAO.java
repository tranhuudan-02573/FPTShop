package vn.edu.hcmuaf.fit.api.cer;

import org.jdbi.v3.core.Handle;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.db.JDBiConnector;

import java.sql.Timestamp;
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
        return list1(" * ", " and  userId = " + id + " and status = '" + status + "'", Certificate.class);
    }

    public void create(Certificate myCertificate) {
        insert("insert into certificates (userId,startDate,endDate,data,status,created_at,updated_at) values ( :t.userId,:t.startDate,:t.endDate,:t.data,:t.status,:t.created_at,:t.updated_at)", myCertificate);
    }

    public boolean updateCertificateStatus(int userId, String currentStatus, String newStatus) {
        System.out.println("User Id :" + userId);
        System.out.println("currentStatus :" + currentStatus);
        String sql = "UPDATE certificates SET status = :newStatus, updated_at = :updated_at WHERE userId = :userId AND status = :currentStatus";
        Timestamp now = new Timestamp(System.currentTimeMillis());

        return JDBiConnector.get().withHandle(handle -> {
            int updatedRows = handle.createUpdate(sql)
                    .bind("userId", userId)
                    .bind("currentStatus", currentStatus)
                    .bind("newStatus", newStatus)
                    .bind("updated_at", now)
                    .execute();
            return updatedRows > 0;
        });
    }
}
