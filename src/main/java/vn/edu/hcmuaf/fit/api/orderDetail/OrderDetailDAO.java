package vn.edu.hcmuaf.fit.api.orderDetail;

import vn.edu.hcmuaf.fit.dao.AbstractDAO;

import java.sql.Timestamp;

public class OrderDetailDAO extends AbstractDAO<OrderDetail> {
    public OrderDetailDAO() {
        super("order_detail");
    }
    private static OrderDetailDAO instance;
    public static OrderDetailDAO getInstance() {
        if (instance == null) {
            instance = new OrderDetailDAO( );
        }
        return instance;
    }
    public boolean save(OrderDetail od) {

        od.setCreated_at(new Timestamp(System.currentTimeMillis()));
        od.setUpdated_at(new Timestamp(System.currentTimeMillis()));

        return insert(" insert into order_detail (quantity,priceOr,priceSale,phoneId,orderId,colorId,capId,created_at,updated_at,totalPrice,priceUnitOr,priceUnitSale)" +
                " values (:t.quantity,:t.priceOr,:t.priceSale,:t.phoneId,:t.orderId,:t.colorId,:t.capId,:t.created_at,:t.updated_at,:t.totalPrice,:t.priceUnitOr,:t.priceUnitSale)", od);

    }

}
