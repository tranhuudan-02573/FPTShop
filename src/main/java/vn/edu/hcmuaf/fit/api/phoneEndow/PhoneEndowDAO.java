package vn.edu.hcmuaf.fit.api.phoneEndow;

import vn.edu.hcmuaf.fit.dao.AbstractDAO;

import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;

public class PhoneEndowDAO extends AbstractDAO<PhoneEndow> {
    public PhoneEndowDAO() {
        super("phone_endow");
    }

    private static PhoneEndowDAO instance;

    public static PhoneEndowDAO getInstance() {
        if (instance == null) {
            instance = new PhoneEndowDAO();
        }
        return instance;
    }

    public void insertPhonePromot(PhoneEndow pp, int id) {
        pp.setPhoneId(id);
        pp.setCreated_at(new Timestamp(System.currentTimeMillis()));
        pp.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        insert("insert into phone_promot(created_at,updated_at,killed_at,phoneId, promotId) " +
                "values(:t.created_at," +
                ":t.updated_at,:t.killed_at,:t.phoneId, :t.promotId)", pp);
    }

    public void insertPhonePromot(PhoneEndow pp) {
        pp.setCreated_at(new Timestamp(System.currentTimeMillis()));
        pp.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        insert("insert into phone_promot(created_at,updated_at,start_at,end_at,phoneId, promotId) " +
                "values(:t.created_at," +
                ":t.updated_at,:t.start_at,end_at,:t.phoneId, :t.promotId)", pp);
    }

    public void deletePhonePromot(PhoneEndow pp) {
        delete("delete from phone_promot where promotId = :t.promotId and phoneId = :t.phoneId", pp);
    }


    public void updatePromotList(List<PhoneEndow> old, List<PhoneEndow> colors) {
        if (old.size() < colors.size()) {
            for (PhoneEndow color : colors) {
                if (checkSame(old, color.getEndowId())) {
                    updatePromot(color, color.getEndowId());
                } else {
                    insertPhonePromot(color, color.getPhoneId());
                }

            }
        }
        if (old.size() > colors.size()) {
            for (PhoneEndow color : old) {
                if (checkSame(colors, color.getEndowId())) {
                    updatePromot(color, color.getEndowId());
                } else {
                    deletePhonePromot(color);
                }
            }
        }
        if (old.size() == colors.size()) {
            for (PhoneEndow color : colors) {
                updatePromot(color, color.getEndowId());
            }
        }
    }

    public void deletePhonePromot(Set<PhoneEndow> s) {
        List<PhoneEndow> imgs = new ArrayList<>(s);
        for (PhoneEndow img : imgs
        ) {
            deletePhonePromot(img);
        }


    }

    private void updatePromot(PhoneEndow c, int pp) {
        c.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        update("update phone_promot set promotId = :t.promotId," +
                "updated_at=:t.updated_at , start_at=:t.start_at,end_at=:t.end_at where phoneId = :t.phoneId and promotId = " + pp, c);
    }

    public boolean updatePromot(PhoneEndow c) {
        c.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        return update("update phone_promot set promotId = :t.promotId," +
                "updated_at=:t.updated_at , start_at=:t.start_at,end_at=:t.end_at where phoneId = :t.phoneId and promotId = :t.promotId", c);
    }

    private boolean checkSame(List<PhoneEndow> s, Integer id) {
        for (PhoneEndow img : s) {
            if ((img.getEndowId().equals(id))) return true;
        }
        return false;
    }

    public void save(List<PhoneEndow> promotList, int id) {
        if (!promotList.isEmpty()) {

            for (PhoneEndow pc : promotList) {
                insertPhonePromot(pc, id);
            }
        }
    }
}
