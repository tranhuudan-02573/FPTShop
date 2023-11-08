package vn.edu.hcmuaf.fit.config.google;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.api.users.User;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class GooglePojo {

    private String id;
    private String email;
    private boolean verified_email;
    private String given_name;
    private String family_name;
    private String picture;

    public User toUser() {
        User user = new User();
        user.setEmail(email);
        user.setName(given_name + " " + family_name);
        user.setAvatar(picture);
        user.setEnable(true);
        user.setActive(false);
        user.setPermission("USER");
        user.setIsDelete(false);
        user.setMethod_pass(false);

        return user;
    }

}
