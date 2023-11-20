package vn.edu.hcmuaf.fit.api.reviews;

import vn.edu.hcmuaf.fit.api.phones.Phone;
import vn.edu.hcmuaf.fit.api.phones.PhoneDAO;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;

import java.sql.Timestamp;

public class ReviewDAO extends AbstractDAO<Review> {
    public ReviewDAO() {
        super("reviews");
    }
    private static ReviewDAO instance;
    public static ReviewDAO getInstance() {
        if (instance == null) {
            instance = new ReviewDAO( );
        }
        return instance;
    }
    public int save(Review r) {

        new PhoneDAO().updateAvgStar(new PhoneDAO().get(" and id=" + r.getPhoneId(), Phone.class, null).get().avg());

        r.setCreated_at(new Timestamp(System.currentTimeMillis()));
        r.setUpdated_at(new Timestamp(System.currentTimeMillis()));

        return insertWithId(" insert into reviews(phoneId,`content`,`star`,created_at,updated_at,reviewerId,userId) " +
                "values(:t.phoneId,:t.content,:t.star,:t.created_at,:t.updated_at,:t.reviewerId,:t.userId) ", r);
    }


    public void delete(Review parseInt) {
        update(" delete from reviews where id=:t.id ", parseInt);
    }


    public boolean updateReview(Review r) {
        r.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        return update(" update reviews set content = :t.content , star =:t.star,updated_at=:t.updated_at where id=:t.id", r);
    }

    public boolean updatteQuestion(Review r) {
        r.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        return update(" update reviews set content = :t.content , typeId =:t.typeId,updated_at=:t.updated_at where id=:t.id", r);
    }
}
