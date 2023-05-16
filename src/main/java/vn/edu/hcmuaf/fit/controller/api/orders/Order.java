/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package vn.edu.hcmuaf.fit.controller.api.orders;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.controller.api.agency.Agency;
import vn.edu.hcmuaf.fit.controller.api.agency.AgencyDAO;
import vn.edu.hcmuaf.fit.controller.api.customer.Customer;
import vn.edu.hcmuaf.fit.controller.api.customer.CustomerDAO;
import vn.edu.hcmuaf.fit.controller.api.orderDetail.OrderDetail;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.model.common.Base;

import java.io.Serializable;
import java.sql.Timestamp;
import java.util.List;

@AllArgsConstructor
@NoArgsConstructor
@Data
public class Order extends Base<Order> implements Serializable {

    private Integer userId;
    private Integer tranportId;
    private String phone;
    private String email;
    private Integer customerId;
    private String status;
    private Integer priceOr;
    private Integer total;
    private Integer billerId;
    private Integer discount;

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


    public User getBiller() {
        return _biller();
    }

    public Customer getCustomer() {
        return _customer();
    }


//    public void setState(String s) {
//        this.order_stateId = new StateDAO().get(" and name='" + s + "'", State.class, null).get().getId();
//    }
//
//    public State _state() {
//        return new StateDAO().get(" and id=" + this.order_stateId, State.class, null).get();
//    }


    public List<OrderDetail> _orderDetails() {
        return new AbstractDAO<OrderDetail>("order_detail").list(" and orderId =" + this.id, OrderDetail.class, null, null, null, null);
    }

    public static void main(String[] args) {
        Order order = new Order();
        order.setId(0);
        System.out.println(order._orderDetails().size());
    }


//    public Code _code() {
//        return new AbstractDAO<Code>("codes").get(" and id=" + this.codeId, Code.class, null).get();
//    }

//    public State _orderState() {
//        return new StateDAO().get(" and id=" + this.order_stateId, State.class, null).get();
//    }


    public User _user() {
        return new AbstractDAO<User>("users").get(" and id=" + this.userId, User.class, null).get();
    }

    public User _biller() {
        return new AbstractDAO<User>("users").get(" and id=" + this.billerId, User.class, null).get();
    }

    public Customer _customer() {
        return new CustomerDAO().get(" and id=" + this.customerId, Customer.class, null).get();
    }

}
