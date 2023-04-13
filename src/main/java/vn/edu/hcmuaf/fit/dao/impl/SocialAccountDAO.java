package vn.edu.hcmuaf.fit.dao.impl;

import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.model.SocialAccount;

import java.sql.Timestamp;

public class SocialAccountDAO extends AbstractDAO<SocialAccount> {

    public SocialAccountDAO() {
        super("social_account");
    }

    public int save(SocialAccount s) {
        s.setCreated_at(new Timestamp(System.currentTimeMillis()));
        s.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        return insertWithId("insert into social_account(`userId`, `provider`,`providerId`, access_token, created_at, `updated_at`) " +
                "values (:t.userId, :t.provider ,:t.providerId, :t.access_token, :t.created_at, :t.updated_at)", s);
    }

    public boolean update(SocialAccount s) {
        s.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        return update("update social_account set `userId`=:t.userId,`provider`=:t.provider,`providerId`=:t.providerId , access_token=:t.access_token," +
                "  `updated_at`=:t.updated_at where id=:t.id", s);
    }

    public void delete(SocialAccount s) {
        update("delete from social_account where id=t:id", s);
    }
}
