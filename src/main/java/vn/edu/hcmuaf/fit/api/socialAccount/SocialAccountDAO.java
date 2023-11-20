package vn.edu.hcmuaf.fit.api.socialAccount;

import vn.edu.hcmuaf.fit.dao.AbstractDAO;

import java.sql.Timestamp;

public class SocialAccountDAO extends AbstractDAO<SocialAccount> {

    public SocialAccountDAO() {
        super("social_account");
    }
    private static SocialAccountDAO instance;
    public static SocialAccountDAO getInstance() {
        if (instance == null) {
            instance = new SocialAccountDAO( );
        }
        return instance;
    }
    public int save(SocialAccount s) {
        s.setCreated_at(new Timestamp(System.currentTimeMillis()));
        s.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        return insertWithId("insert into social_account(`userId`, `provider`,`providerId`, access_token, created_at, `updated_at`,active) " +
                "values (:t.userId, :t.provider ,:t.providerId, :t.access_token, :t.created_at, :t.updated_at,:t.active)", s);
    }

    public boolean update(SocialAccount s) {
        s.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        return update("update social_account set `userId`=:t.userId,`provider`=:t.provider,`providerId`=:t.providerId , access_token=:t.access_token," +
                "  `updated_at`=:t.updated_at where id=:t.id", s);
    }

    public void delete(SocialAccount s) {
        update("delete from social_account where id=t:id", s);
    }

    public void updateActive(int id) {
        update("update social_account set active =true where id=" + id, null);
    }
}
