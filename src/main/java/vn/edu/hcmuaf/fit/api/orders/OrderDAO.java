package vn.edu.hcmuaf.fit.api.orders;

import vn.edu.hcmuaf.fit.api.phoneCap.PhoneCapDAO;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;

import java.sql.Timestamp;

public class OrderDAO extends AbstractDAO<Order> {


    private OrderDAO() {
        super("orders");
    }

    private static OrderDAO instance;
    public static OrderDAO getInstance() {
        if (instance == null) {
            instance = new OrderDAO();
        }
        return instance;
    }


    public void huy(Order order) {
        new PhoneCapDAO().updateHuy(order);

        if (order.getStatus().equalsIgnoreCase("đang vận chuyển"))
            order.setStatus("đã hủy vận chuyển");

        order.setUpdated_at(new Timestamp(System.currentTimeMillis()));

        update("update orders set status=:t.status,updated_at=:t.updated_at where id=:t.id", order);
    }

    public void huyXacNhan(Order order) {
        new PhoneCapDAO().updateHuy(order);

        if (order.getStatus().equalsIgnoreCase("chờ xác nhận"))
            order.setStatus("đã hủy xác nhận");

        order.setUpdated_at(new Timestamp(System.currentTimeMillis()));

        update("update orders set status=:t.status,updated_at=:t.updated_at where id=:t.id", order);
    }


    public int save(Order order) {

        order.setCreated_at(new Timestamp(System.currentTimeMillis()));
        order.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        int id = insertWithId(" insert into orders (userId,customerId,total,created_at,updated_at,billerId,priceOr,discount,feeship,status,priceSale,totalMount,timeTran,WardCode,DistrictID,ProvinceID,height,length,width,weight,agencyId,email,phone,method,billId) " + "values (:t.userId,:t.customerId,:t.total,:t.created_at,:t.updated_at,:t.billerId,:t.priceOr,:t.discount,:t.feeship,:t.status,:t.priceSale,:t.totalMount,:t.timeTran,:t.wardCode,:t.districtID,:t.provinceID,:t.height,:t.length,:t.width,:t.weight,:t.agencyId,:t.email,:t.phone,:t.method,:t.billId)", order);
        return id;
    }


    public void updateAccept(Order order) {
        order.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        update("update orders set status=:t.status,updated_at=:t.updated_at,tranportId=:t.tranportId where id=:t.id", order);

    }

}
