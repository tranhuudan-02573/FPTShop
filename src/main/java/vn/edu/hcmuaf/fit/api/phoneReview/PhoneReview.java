package vn.edu.hcmuaf.fit.api.phoneReview;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.api.reviews.Review;
import vn.edu.hcmuaf.fit.api.reviews.ReviewDAO;
import vn.edu.hcmuaf.fit.commnon.Base;

import java.io.Serializable;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class PhoneReview extends Base<PhoneReview> implements Serializable {
    private Integer commentId;
    private Integer replyId;

    public Review _comment() {
        return ReviewDAO.getInstance()
                .get(" and isReply=false   and id=" + this.commentId, Review.class, null).get();
    }

    public Review _reply() {
        return ReviewDAO.getInstance().get(" and isReply=true and star is null  and id= " + this.replyId, Review.class, null).get();
    }

}
