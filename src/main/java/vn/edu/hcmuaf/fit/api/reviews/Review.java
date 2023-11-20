package vn.edu.hcmuaf.fit.api.reviews;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.api.phoneReview.PhoneReview;
import vn.edu.hcmuaf.fit.api.phoneReview.PhoneReviewDAO;
import vn.edu.hcmuaf.fit.api.phones.Phone;
import vn.edu.hcmuaf.fit.api.phones.PhoneDAO;
import vn.edu.hcmuaf.fit.api.reviewers.Reviewer;
import vn.edu.hcmuaf.fit.api.reviewers.ReviewerDAO;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.api.users.UserDAO;
import vn.edu.hcmuaf.fit.helper.format.FormatTime;
import vn.edu.hcmuaf.fit.commnon.Base;

import java.io.Serializable;
import java.sql.Timestamp;
import java.time.Period;
import java.util.List;
import java.util.StringTokenizer;

@Data
@NoArgsConstructor
@AllArgsConstructor
@JsonIgnoreProperties(ignoreUnknown = true, value = {"name", "phone", "email"})
public class Review extends Base<Review> implements Serializable {
    private String content;
    private Integer star;
    private Integer userId;
    private Integer phoneId;
    private Integer reviewerId;
//    private Reviewer reviewer;

    public Reviewer getReviewer() {
        return _reviewer();
    }

    public User getUser() {
        return _user();
    }

    public ReviewView toReviewView(int id) {
        ReviewView reviewView = new ReviewView();
        reviewView.setAvatar(avatar());
        reviewView.setContent(this.content);
        reviewView.setStar(this.star);
        reviewView.setCreatedAt(FormatTime.format(this.created_at, true));
        if (this.userId != null) {
            reviewView.setIsBuy(_user().isBuy(id));
        } else
            reviewView.setIsBuy(false);
        reviewView.setName(getName());


        return reviewView;
    }

    public Reviewer _reviewer() {
        return new ReviewerDAO().get("and id= " + this.reviewerId, Reviewer.class, null).get();
    }

    public String getName() {
        if (this.userId != null) {
            return _user().getName();
        } else {
            return _reviewer().getName();
        }
    }

    public String avatar() {
        StringBuilder rs = new StringBuilder();
        String name = "";
        if (this.userId != null) {
            name = _user().getName();
        } else {
            name = _reviewer().getName();
        }
        StringTokenizer st = new StringTokenizer(name);
        String[] sts = name.trim().toUpperCase().split(" ");
        int start = 0;
        if (sts.length > 2) start = sts.length - 3;

        for (int i = start; i < sts.length; i++) {
            rs.append(sts[i].charAt(0));
        }
        return rs.toString();
    }

    public Period period() {

        return Period.between(updated_at.toLocalDateTime().toLocalDate(), new Timestamp(System.currentTimeMillis()).toLocalDateTime().toLocalDate());
    }

    public User _user() {
        return new UserDAO().get(" and id =" + this.userId, User.class, null).get();
    }

    public Phone _phone() {
        return new PhoneDAO().get(" and id =" + this.phoneId, Phone.class, null).orElse(null);
    }


    public List<PhoneReview> _reply() {
        return new PhoneReviewDAO().list("  and commentId =" + this.id, PhoneReview.class, null, null, null, null);
    }


}
