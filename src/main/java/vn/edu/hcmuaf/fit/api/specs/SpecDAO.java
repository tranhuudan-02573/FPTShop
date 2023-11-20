package vn.edu.hcmuaf.fit.api.specs;

import vn.edu.hcmuaf.fit.dao.AbstractDAO;

import java.sql.Timestamp;

public class SpecDAO extends AbstractDAO<Spec> {
    public SpecDAO() {
        super("specs");
    }
    private static SpecDAO instance;
    public static SpecDAO getInstance() {
        if (instance == null) {
            instance = new SpecDAO();
        }
        return instance;
    }
    public int insertSpec(Spec pp) {

        pp.setCreated_at(new Timestamp(System.currentTimeMillis()));
        pp.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        return insertWithId("insert into specs (`name`,created_at,updated_at, spec_typeId)" +
                        " values(:t.name,:t.created_at,:t.updated_at,:t.spec_typeId)",
                pp);
    }

    public void deleteSpec(Spec c) {
        delete("delete from specs  where id = :t.id", c);
    }


    public void updateSpec(Spec c) {
        c.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        update("update specs set `name` = :t.name,`key`=:t.key,updated_at = :t.updated_at, spec_typeId = :t.spec_typeId where id = :t.id", c);
    }

}
