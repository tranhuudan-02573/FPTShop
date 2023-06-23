package vn.edu.hcmuaf.fit.controller.api.phoneEndow;

import vn.edu.hcmuaf.fit.dao.AbstractDAO;

import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;

public class PhoneEndowDAO extends AbstractDAO<PhoneEndow> {
    public PhoneEndowDAO() {
        super("phone_endow");
    }


    public void insertPhonePromot(PhoneEndow pp) {
        pp.setCreated_at(new Timestamp(System.currentTimeMillis()));
        pp.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        insert("insert into phone_endow(created_at,updated_at,start_at,end_at,phoneId, endowId) " +
                "values(:t.created_at,:t.updated_at,:t.start_at,:t.end_at,:t.phoneId, :t.endowId)", pp);
    }

    public void deletePhonePromot(PhoneEndow pp) {
        delete("delete from phone_promot where promotId = :t.promotId and phoneId = :t.phoneId", pp);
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

}
