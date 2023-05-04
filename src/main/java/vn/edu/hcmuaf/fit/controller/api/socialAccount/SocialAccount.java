package vn.edu.hcmuaf.fit.controller.api.socialAccount;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;
import vn.edu.hcmuaf.fit.model.common.Base;
import vn.edu.hcmuaf.fit.controller.api.users.User;

import java.io.Serializable;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class SocialAccount extends Base<SocialAccount> implements Serializable {
    private Integer userId;
    private String provider;
    private String providerId;
    private Boolean active;
    private String access_token;

    public User _user() {
        return new UserDAO().get("and id= " + this.userId, User.class, null).get();
    }
}
