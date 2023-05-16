package vn.edu.hcmuaf.fit.controller.api.orderDetail;

import vn.edu.hcmuaf.fit.dao.AbstractDAO;

import java.sql.Timestamp;

public class OrderDetailDAO extends AbstractDAO<OrderDetail> {
    public OrderDetailDAO() {
        super("order_detail");
    }

    public boolean save(OrderDetail od) {

        od.setCreated_at(new Timestamp(System.currentTimeMillis()));
        od.setUpdated_at(new Timestamp(System.currentTimeMillis()));

<<<<<<< Updated upstream
        return insert(" insert into order_detail (quantity,priceOr,priceSale,phoneId,orderId,colorId,capId,created_at,updated_at,totalPrice,priceUnitOr,priceUnitSale)" +
                " values (:t.quantity,:t.priceOr,:t.priceSale,:t.phoneId,:t.orderId,:t.colorId,:t.capId,:t.created_at,:t.updated_at,:t.totalPrice,:t.priceUnitOr,:t.priceUnitSale)", od);
=======
        return insert(" insert into order_detail (quantity,priceOr,priceSale,phoneId,orderId,colorId,created_at,updated_at)" +
                " values (:t.quantity,:t.priceOr,:t.priceSale,:t.phoneId,:t.orderId,:t.colorId,:t.created_at,:t.updated_at)", od);
>>>>>>> Stashed changes

    }

}
