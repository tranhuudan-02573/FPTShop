/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package vn.edu.hcmuaf.fit.controller.api.images;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.controller.api.phones.Phone;
import vn.edu.hcmuaf.fit.controller.api.phones.PhoneDAO;
import vn.edu.hcmuaf.fit.model.common.Base;

import java.io.Serializable;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class Image extends Base<Image> implements Serializable {
    private Integer phoneId;
    private String link;
    private Phone phone;


    public Phone getPhone() {
        return _phone();
    }

    public Phone _phone() {
        return new PhoneDAO().get("and id= " + this.phoneId, Phone.class, null).get();
    }


}
