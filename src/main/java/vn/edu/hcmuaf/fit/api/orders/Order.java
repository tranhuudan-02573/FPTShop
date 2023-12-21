/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package vn.edu.hcmuaf.fit.api.orders;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.api.agency.Agency;
import vn.edu.hcmuaf.fit.api.agency.AgencyDAO;
import vn.edu.hcmuaf.fit.api.bills.Bill;
import vn.edu.hcmuaf.fit.api.bills.BillDAO;
import vn.edu.hcmuaf.fit.api.customer.Customer;
import vn.edu.hcmuaf.fit.api.customer.CustomerDAO;
import vn.edu.hcmuaf.fit.api.orderDetail.OrderDetail;
import vn.edu.hcmuaf.fit.api.orderDetail.OrderDetailDAO;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.api.users.UserDAO;
import vn.edu.hcmuaf.fit.commnon.Base;

import java.io.Serializable;
import java.sql.Timestamp;
import java.util.List;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class Order extends Base<Order> implements Serializable {

    private Integer userId;
    private String tranportId;
    private String phone;
    private String email;
    private Integer customerId;
    private String status;
    private Integer priceOr;
    private Integer total;
    private Integer billerId;
    private String method;
    private Integer discount;
    private Integer billId;

    private Integer priceSale;
    private Integer totalMount;

    private Integer transportId;
    private Integer agencyId;
    private Integer feeship;
    private Integer provinceID;
    private Integer districtID;
    private String wardCode;
    private Timestamp timeTran;
    private Double height;
    private Double weight;
    private Double length;
    private Double width;


    public Agency _agency() {
        return new AgencyDAO().get(" and id = " + agencyId, Agency.class, null).get();
    }


    public List<OrderDetail> _orderDetails() {
        return OrderDetailDAO.getInstance().list(" and orderId =" + this.id, OrderDetail.class, null, null, null, null);
    }


    public User _user() {
        return UserDAO.getInstance().get(" and id=" + this.userId, User.class, null).get();
    }

    public User _biller() {
        return UserDAO.getInstance().get(" and id=" + this.billerId, User.class, null).get();
    }

    public Customer _customer() {
        return CustomerDAO.getInstance()
                .get(" and id=" + this.customerId, Customer.class, null).get();
    }

    public Bill _bill() {
        return BillDAO.getInstance().getBill(" and id = " + billId).get();
    }

    public String getName() {
        return this.userId != null ? _user().getName() : _customer().getName();
    }

    public String getAddress() {
        return this.userId != null ? _user().getAddress() : _customer().getAddress();
    }
}
