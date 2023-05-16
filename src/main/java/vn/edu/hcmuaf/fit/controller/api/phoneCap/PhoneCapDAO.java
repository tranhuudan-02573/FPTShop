package vn.edu.hcmuaf.fit.controller.api.phoneCap;

import vn.edu.hcmuaf.fit.controller.api.agency.Agency;
import vn.edu.hcmuaf.fit.controller.api.agency.AgencyDAO;
import vn.edu.hcmuaf.fit.controller.api.orderDetail.OrderDetail;
import vn.edu.hcmuaf.fit.controller.api.orders.Order;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.until.CookieUntil;

import javax.servlet.http.HttpServletRequest;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;

public class PhoneCapDAO extends AbstractDAO<PhoneCap> {
    public PhoneCapDAO() {
        super("phone_cap");
    }

    public void insertPhoneCap(PhoneCap pcap, int id) {
        pcap.setPhoneId(id);
        pcap.setCreated_at(new Timestamp(System.currentTimeMillis()));
        pcap.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        insert("insert into phone_cap(created_at,updated_at,phoneId, capId) " + "values(:t.created_at," + ":t.updated_at,:t.phoneId, :t.capId)", pcap);
    }

    public Integer getQuantity(HttpServletRequest request, int phoneId, int capId) {

        String tinh = CookieUntil.get("tinh", request);
        String huyen = CookieUntil.get("huyen", request);
        String xa = CookieUntil.get("xa", request);

        Agency agency = new AgencyDAO().get(" and ProvinceID=" + tinh + " and DistrictID=" + huyen + " and WardCode=" + xa, Agency.class, null).get();

        return get(" and status ='còn hàng' and agencyId = " + agency.getId() + " and phoneId=" + phoneId + " and capId=" + capId, PhoneCap.class, null).get().getQuantity();
    }

    public void insertPhoneCap(PhoneCap pcap) {
        pcap.setCreated_at(new Timestamp(System.currentTimeMillis()));
        pcap.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        insert("insert into phone_cap(created_at,updated_at,phoneId, capId,phone_capId) " + "values(:t.created_at," + ":t.updated_at,:t.phoneId, :t.capId,:t.phone_capId)", pcap);
    }

    public void updateCapList(List<PhoneCap> old, List<PhoneCap> colors) {
        if (old.size() < colors.size()) {
            for (PhoneCap color : colors) {
                if (checkSame(old, color.getCapId())) {
                    updateCap(color, color.getCapId());
                } else {
                    insertPhoneCap(color, color.getPhoneId());
                }

            }
        }
        if (old.size() > colors.size()) {
            for (PhoneCap color : old) {
                if (checkSame(colors, color.getCapId())) {
                    updateCap(color, color.getCapId());
                } else {
                    deleteCap(color);
                }

            }
        }
        if (old.size() == colors.size()) {
            for (PhoneCap color : colors) {
                updateCap(color, color.getCapId());
            }
        }

    }

    public void deletePhoneCap(Set<PhoneCap> s) {
        List<PhoneCap> imgs = new ArrayList<>(s);
        for (PhoneCap img : imgs) {
            deleteCap(img);
        }


    }

    private void updateCap(PhoneCap c, int capid) {
        c.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        update("update phone_cap set capId = :t.capId," + "updated_at=:t.updated_at where phoneId = :t.phoneId and capId = '" + capid + "'", c);


    }

    public boolean updateCap(PhoneCap c) {
        c.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        return update("update phone_cap set capId = :t.capId," + "updated_at=:t.updated_at,phone_capId=:t.phone_capId where phoneId = :t.phoneId and capId = :t.capId", c);


    }

    public void deleteCap(PhoneCap img) {

        delete("delete from phone_cap where phoneId =:t.phoneId and capId = :t.capId", img);

    }

    private boolean checkSame(List<PhoneCap> s, Integer name) {
        for (PhoneCap img : s) {
            if ((img.getCapId().equals(name))) return true;
        }
        return false;


    }

    public void save(List<PhoneCap> capList, int id) {
        if (!capList.isEmpty()) {

            for (PhoneCap pc : capList) {
                insertPhoneCap(pc, id);
            }
        }
    }

    public void updateSL(Integer phoneId, Integer capId, Integer quantity) {
        PhoneCap phoneCap = this.get(" and phoneId=" + phoneId + " and capId=" + capId, PhoneCap.class, null).get();
        phoneCap.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        if (phoneCap.getQuantity() - quantity == 0 && phoneCap.getStatus().equalsIgnoreCase("còn hàng")) {
            phoneCap.setStatus("đã hết hàng");
        }
        phoneCap.setQuantity(phoneCap.getQuantity() - quantity);
        this.update("update phone_cap set quantity = :t.quantity, updated_at = :t.updated_at,status=:t.status where phoneId = :t.phoneId and capId = :t.capId  ", phoneCap);

    }

    public void updateHuy(Order order) {

        List<OrderDetail> orderDetails = order._orderDetails();


        for (OrderDetail od : orderDetails
        ) {
            PhoneCap phoneCap = this.get(" and phoneId=" + od.getPhoneId() + " and capId=" + od.getCapId(), PhoneCap.class, null).get();
            phoneCap.setUpdated_at(new Timestamp(System.currentTimeMillis()));
            phoneCap.setQuantity(phoneCap.getQuantity() + od.getQuantity());
            if (phoneCap.getQuantity() == 0 && phoneCap.getStatus().equalsIgnoreCase("đã hết hàng")) {
                phoneCap.setStatus("còn hàng");
            }
            this.update("update phone_cap set quantity =:t.quantity , updated_at = :t.updated_at , status = :t.status where phoneId = :t.phoneId and capId = :t.capId ", phoneCap);

        }


    }
}
