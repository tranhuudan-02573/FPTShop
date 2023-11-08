package vn.edu.hcmuaf.fit.commnon;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.api.users.UserDAO;
import vn.edu.hcmuaf.fit.api.users.User;

import java.io.Serializable;
import java.sql.Timestamp;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Log extends Item implements Serializable {
    private String level;
    private String url;
    private String content;
    private String method;
    private String src;
    private String ip;
    private Integer userId;
    private Integer id;
    private Timestamp created_at;
    private Timestamp updated_at;

    public User _user() {
        return new UserDAO().get(" and id=" + this.userId, User.class, null).get();
    }

    @Override
    public String[] toArray() {
        return new String[]{String.valueOf(id),
                level, url, content, method, src, ip, String.valueOf(userId), String.valueOf(created_at), String.valueOf(updated_at)
        };
    }
}
