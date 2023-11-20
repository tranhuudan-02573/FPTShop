package vn.edu.hcmuaf.fit.api.endows;

import vn.edu.hcmuaf.fit.dao.AbstractDAO;

import java.sql.Timestamp;

public class EndowDAO extends AbstractDAO<Endow> {

    public EndowDAO() {
        super("endows");

    }
    private static EndowDAO instance;
    public static EndowDAO getInstance() {
        if (instance == null) {
            instance = new EndowDAO();
        }
        return instance;
    }

    public void save(Endow c) {
        c.setCreated_at(new Timestamp(System.currentTimeMillis()));
        c.setUpdated_at(new Timestamp(System.currentTimeMillis()));

        insert(" insert into endows (name,updated_at,created_at) values (:t.name,:t.created_at,:t.updated_at)", c);
    }


//    public List<Promot> list(int[] s) {
//        List<Promot> rs = new ArrayList<>();
//
//        for (int i : s
//        ) {
//            rs.add(get(" and id = " + i, Promot.class, null).get());
//        }
//        return rs;
//
//    }

//    public int insertPromot(Promot pp) {
//
//        pp.setCreated_at(new Timestamp(System.currentTimeMillis()));
//        pp.setUpdated_at(new Timestamp(System.currentTimeMillis()));
//
//        return insertWithId("insert into promots (name,created_at,updated_at)" +
//                        " values(:t.name,:t.created_at,:t.updated_at)",
//                pp);
//    }

//    public void deletePromot(Promot c) {
//        delete("delete from promots  where id = :t.id", c);
//
//    }


//    public void updatePromot(Promot c) {
//        c.setUpdated_at(new Timestamp(System.currentTimeMillis()));
//        update("update promots set name = :t.name,updated_at = :t.updated_at where id = :t.id", c);
//
//
//    }
}
