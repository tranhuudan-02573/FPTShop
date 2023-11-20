package vn.edu.hcmuaf.fit.api.phones;

import vn.edu.hcmuaf.fit.dao.AbstractDAO;

import java.sql.Timestamp;

public class PhoneDAO extends AbstractDAO<Phone> {
    public PhoneDAO() {
        super("phones");
    }
    private static PhoneDAO instance;
    public static PhoneDAO getInstance() {
        if (instance == null) {
            instance = new PhoneDAO();
        }
        return instance;
    }
    public void updateDelete(Phone phone) {
        if (new PhoneDAO().get(" and id=" + phone.getId(), Phone.class, null).get().getIsDelete()) {
            phone.setRestored_at(new Timestamp(System.currentTimeMillis()));
            update("update phones set restored_by=:t.restored_by,restored_at=:t.restored_at,isDelete=false where id=:t.id", phone);

        }
    }

    public int savePhone(Phone phone) {
        phone.setCreated_at(new Timestamp(System.currentTimeMillis()));
        phone.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        return insertWithId("insert into phones (isDelete,avgstar,`enable`,`name`,content,created_at,updated_at,thumbnail,`desc`,brandId,modelId,saleId,created_by,isNew,weight,height,length,width,installment) " +
                "values (:t.isDelete,:t.avgstar,:t.enable,:t.name,:t.content,:t.created_at,:t.updated_at,:t.thumbnail,:t.desc,:t.brandId,:t.modelId,:t.saleId,:t.created_by,:t.isNew,:t.weight,:t.height,:t.length,:t.width,:t.installment)", phone);
    }

    public void deletePhone(Phone phone) {
        delete("delete from phones where id = :t.id", phone);
    }

    public void updatePhone(Phone phone) {
        phone.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        update("update phones set `enable` = :t.enable, `name` = :t.name, content = :t.content, updated_at = :t.updated_at, thumbnail = :t.thumbnail, `desc` = :t.desc, brandId = :t.brandId, modelId = :t.modelId, saleId = :t.saleId,  isNew = :t.isNew, weight = :t.weight, height = :t.height, length = :t.length, width = :t.width, installment = :t.installment where id = :t.id", phone);
    }


    public void deleteSoftPhone(Phone phone) {
        Boolean b = new PhoneDAO().get(" and id=" + phone.getId(), Phone.class, null).get().getIsDelete();
        System.out.println(b);
        if (b == null || !b) {
//            phone.setDeleted_at(new Timestamp(System.currentTimeMillis()));
            update("update phones set  isDelete=true,deleted_at =:t.deleted_at,deleted_by=:t.deleted_by where id = :t.id ", phone);
        }
    }


    public void delete(Phone phone) {
        update(" delete from phones where id=:t.id", phone);
    }

    public void updateAvgStar(double avg) {

        update("update phones set avgStar=" + avg, null);

    }
}
