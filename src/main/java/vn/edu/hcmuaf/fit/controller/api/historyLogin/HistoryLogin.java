package vn.edu.hcmuaf.fit.controller.api.historyLogin;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;
import vn.edu.hcmuaf.fit.model.common.Base;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class HistoryLogin extends Base<HistoryLogin> {

    private String userAgent;
    private String ip;
    private String browser;
    private String device;
    private Integer userId;

    public User _user() {
        return new UserDAO().get(" and id = " + this.userId, User.class, null).orElse(null);
    }

}
