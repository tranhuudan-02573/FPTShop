/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package vn.edu.hcmuaf.fit.api.agency;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.api.users.UserDAO;
import vn.edu.hcmuaf.fit.commnon.Base;

import java.io.Serializable;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class Agency extends Base<Agency> implements Serializable {
    private Integer userId;
    private String address;
    private String phone;
    private String email;
    private Integer provinceID;
    private Integer districtID;
    private String wardCode;
    private String name;
    private Boolean enable;


    public User _users() {
        return new UserDAO().get(" and id=" + this.userId, User.class, null).get();
    }


}


