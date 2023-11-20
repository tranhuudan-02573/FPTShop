package vn.edu.hcmuaf.fit.api.agency;

import vn.edu.hcmuaf.fit.dao.AbstractDAO;

import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

public class AgencyDAO extends AbstractDAO<Agency> {
    public AgencyDAO() {
        super("agencys");
    }
    private static AgencyDAO instance;
    public static AgencyDAO getInstance() {
        if (instance == null) {
            instance = new AgencyDAO();
        }
        return instance;
    }

    public int save(Agency a) {
        a.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        a.setCreated_at(new Timestamp(System.currentTimeMillis()));
        return insertWithId(" insert into agencys(userId,address,created_at,updated_at,WardCode,DistrictID,ProvinceID,phone,email,name,enable) values(:t.userId,:t.address,:t.created_at,:t.updated_at,:t.wardCode,:t.districtID,:t.provinceID,:t.phone,:t.email,:t.name,:t.enable)  ", a);
    }


    public boolean update(Agency a) {
        a.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        return update(" update actions set `code` =:t.code,`group`=:t.group,`updated_at`=:t.updated_at where id=:t.id", a);
    }

    public Agency getMin(int tinh, int huyen, String xa) {

        List<Agency> agencies = new AgencyDAO().list1("ProvinceID", "", Agency.class);

        List<Integer> tinhmin = new ArrayList<>();
        for (Agency aa : agencies
        ) {
            tinhmin.add(aa.getProvinceID());
        }

        int tinhmin2 = findClosest(tinhmin, tinh);

        List<Agency> agencies2 = new AgencyDAO().list(" and ProvinceID = " + tinhmin2, Agency.class, null, null, null, null);

        List<Integer> huyenmin = new ArrayList<>();

        for (Agency aa : agencies2
        ) {
            huyenmin.add(aa.getDistrictID());
        }

        int huyenmin2 = findClosest(huyenmin, huyen);


        List<Agency> agencies3 = new AgencyDAO().list(" and DistrictID = " + huyenmin2, Agency.class, null, null, null, null);

        List<Integer> xamin = new ArrayList<>();
        for (Agency aa : agencies3
        ) {
            xamin.add(Integer.parseInt(aa.getWardCode()));
        }

        Integer xamin2 = findClosest(xamin, Integer.parseInt(xa));


        return get(" and ProvinceID = " + tinhmin2 + " and DistrictID = " + huyenmin2 + " and WardCode = " + xamin2, Agency.class, null).get();
    }

    public static int findClosest(List<Integer> numbers, int target) {
        int minDiff = Integer.MAX_VALUE;
        int closest = target;

        for (int num : numbers) {
            int diff = Math.abs(num - target);

            if (diff < minDiff) {
                minDiff = diff;
                closest = num;
            }
        }

        return closest;
    }


    public void delete(Agency a) {
        update(" delete from actions where id=:t.id ", a);
    }

}
