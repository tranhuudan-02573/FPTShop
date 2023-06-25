package vn.edu.hcmuaf.fit.controller.api.phones;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.NonNull;
import vn.edu.hcmuaf.fit.controller.api.agency.Agency;
import vn.edu.hcmuaf.fit.controller.api.agency.AgencyDAO;
import vn.edu.hcmuaf.fit.controller.api.brands.Brand;
import vn.edu.hcmuaf.fit.controller.api.brands.BrandDAO;
import vn.edu.hcmuaf.fit.controller.api.imageColor.ImageColor;
import vn.edu.hcmuaf.fit.controller.api.imageColor.ImageColorDAO;
import vn.edu.hcmuaf.fit.controller.api.images.Image;
import vn.edu.hcmuaf.fit.controller.api.images.ImageDAO;
import vn.edu.hcmuaf.fit.controller.api.models.Model;
import vn.edu.hcmuaf.fit.controller.api.models.ModelDAO;
import vn.edu.hcmuaf.fit.controller.api.orderDetail.OrderDetail;
import vn.edu.hcmuaf.fit.controller.api.orderDetail.OrderDetailDAO;
import vn.edu.hcmuaf.fit.controller.api.phoneCap.PhoneCap;
import vn.edu.hcmuaf.fit.controller.api.phoneCap.PhoneCapDAO;
import vn.edu.hcmuaf.fit.controller.api.phoneColor.PhoneColor;
import vn.edu.hcmuaf.fit.controller.api.phoneColor.PhoneColorDAO;
import vn.edu.hcmuaf.fit.controller.api.phoneEndow.PhoneEndow;
import vn.edu.hcmuaf.fit.controller.api.phoneEndow.PhoneEndowDAO;
import vn.edu.hcmuaf.fit.controller.api.phonePromot.PhonePromot;
import vn.edu.hcmuaf.fit.controller.api.phonePromot.PhonePromotDAO;
import vn.edu.hcmuaf.fit.controller.api.phoneSpec.PhoneSpec;
import vn.edu.hcmuaf.fit.controller.api.phoneSpec.PhoneSpecDAO;
import vn.edu.hcmuaf.fit.controller.api.reviews.Review;
import vn.edu.hcmuaf.fit.controller.api.reviews.ReviewDAO;
import vn.edu.hcmuaf.fit.controller.api.sales.Sale;
import vn.edu.hcmuaf.fit.controller.api.sales.SaleDAO;
import vn.edu.hcmuaf.fit.controller.api.specType.SpecType;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;
import vn.edu.hcmuaf.fit.model.common.Base;

import java.io.Serializable;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.sql.Timestamp;
import java.util.*;

import static vn.edu.hcmuaf.fit.constant.Variable.Global.AGENCY;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Phone extends Base<Phone> implements Serializable {


    private String name;
    private String content;
    private String thumbnail;
    private String desc;
    private Integer brandId;
    private Integer modelId;
    private Integer saleId;

    private Double height;
    private Double weight;
    private Double length;
    private Double width;
    private Boolean isNew;
    private Boolean isDelete;

    private Boolean enable;
    private Boolean installment;
    private Integer created_by;
    private Integer updated_by;
    private Double avgstar;

    private Integer deleted_by;
    private Timestamp deleted_at;
    private Integer restored_by;
    private Timestamp restored_at;

    public User _deleteBy() {
        return new UserDAO().get(" and id=" + this.deleted_by, User.class, null).orElse(null);
    }

    public static void main(String[] args) {
        Phone phone = new Phone();
        phone.setBrandId(1);
        System.out.println(phone._brand().getCountry());
    }
    public boolean getNew() {
        return this.isNew;
    }


    public User _createdBy() {
        return new UserDAO().get(" and id=" + created_by, User.class, null).orElse(null);
    }


    public List<Review> _reviews() {
        return new ReviewDAO().list("  and phoneId =" + this.id, Review.class, null, null, null, null);
    }


    public int count(int i) {

        return Integer.parseInt(new ReviewDAO().getCustom("count(id)", " and star=" + i + " and phoneId=" + this.id));
    }

    public int count() {
        return Integer.parseInt(new ReviewDAO().getCustom(" count(id) ", "    and phoneId=" + this.id));

    }


    //to reviewView
    public ReviewView toReviewView(int star) {
        ReviewView reviewView = new ReviewView();
        reviewView.setTotal(this.count());
        reviewView.setAvg(this.avg());
        reviewView.setTotalStar(this.count(star));
        reviewView.setAvgStar(this.avg(star));
        return reviewView;
    }

    public double avg(int i) {
        if (count() == 0) return 0;
        double rs = ((double) count(i) / (double) count());
        BigDecimal bd = new BigDecimal(rs);
        bd = bd.setScale(2, RoundingMode.HALF_UP);
        return bd.doubleValue();
    }

    public double avg() {

        double rs = 0;
        if (count() == 0) return 0;

        for (int i = 1; i <= 5; i++) {
            rs += i * ((double) count(i) / (double) count());
        }

        BigDecimal bd = new BigDecimal(rs).setScale(2, RoundingMode.HALF_UP);
        return bd.doubleValue();
    }

    public List<OrderDetail> _orderDetails() {
        return new OrderDetailDAO().list(" and phoneId =" + this.id, OrderDetail.class, null, null, null, null);
    }


    public List<Image> _images() {
        return new ImageDAO().list(" and phoneId =" + this.id, Image.class, null, null, null, null);
    }

    public List<ImageColor> _imageColors() {
        return new ImageColorDAO().list(" and phone_colorId =" + getPhoneColor2().getColorId(), ImageColor.class, null, null, null, null);
    }

    public List<PhoneSpec> _specs() {
        return new PhoneSpecDAO().list(" and phoneId =" + this.id, PhoneSpec.class, null, null, null, null);
    }

    public List<PhoneColor> _colors() {
        return new PhoneColorDAO().list(" and phoneId =" + this.id, PhoneColor.class, null, null, null, null);
    }

    public List<PhonePromot> _promots() {
        return new PhonePromotDAO().list(" and phoneId =" + this.id, PhonePromot.class, null, null, null, null);
    }

    public List<PhoneEndow> _endows() {
        return new PhoneEndowDAO().list(" and phoneId =" + this.id, PhoneEndow.class, null, null, null, null);
    }

    public String getSpecValue(String sp) {

        List<PhoneSpec> pss = _specs();
        for (PhoneSpec ps : pss
        ) {
            if (ps._spec().getName().equals(sp)) {
                return ps.getValue();
            }

        }
        return null;


    }


    public List<PhoneCap> _caps(String tinh) {
        return new PhoneCapDAO().list(" and priceOr is not null and phoneId =" + this.id+" and agencyId= "+new AgencyDAO().get(" and provinceID="+ tinh,Agency.class,null).get().getId(), PhoneCap.class, null, null, null, null);
    }

    public PhoneCap phoneCapDefault( String re) {
        return _caps(re).get(0);
    }

    private String capId;
    private String colorId;

    public PhoneCap getPhoneCap2(String tinh) {
        if (capId == null) return phoneCapDefault(tinh);
        return new PhoneCapDAO().get(" and phoneId = " + this.id + " and capId =" + capId, PhoneCap.class, null).orElse(null);
    }

    public List<Agency> getAgencyAll(@NonNull String tinh) {

        return new AgencyDAO().list(" and ProvinceID = " + tinh, Agency.class, null, null, null, null);

    }

    public PhoneCap checkPhoneCap(@NonNull String tinh) {
        PhoneCap pc = null;
        PhoneCap phoneCap1 = getPhoneCap2(tinh);
        for (Agency a : getAgencyAll(tinh)
        ) {
            pc = new PhoneCapDAO().get(" and phoneId =" + phoneCap1.getPhoneId() + " and capId =" + phoneCap1.getCapId() + " and agencyId =" + a.getId(), PhoneCap.class, null).orElse(null);
            if (pc != null && pc.getStatus().equalsIgnoreCase("còn hàng")) break;
        }

        return pc;


    }

    public List<Agency> checkAgency(PhoneCap pc) {
        return new AgencyDAO().list(" and phone_cap.status='còn hàng' and agencys.enable is true  and phone_cap.capId =" + pc.getCapId() + " and phoneId = " + pc.getPhoneId(), Agency.class, null, null, null, AGENCY);
    }

    public PhoneColor getPhoneColor2() {
        if (colorId == null) return phoneColorDefault();
        return new PhoneColorDAO().get(" and  phoneId = " + this.id + " and colorId =" + colorId, PhoneColor.class, null).orElse(null);
    }

    public PhoneColor phoneColorDefault() {
        return _colors().get(0);
    }

    public List<SpecType> _specTypes() {

        Set<SpecType> rs = new HashSet<>();

        List<PhoneSpec> pss = _specs();

        for (PhoneSpec ps : pss
        ) {
            rs.add(ps._spec()._specType());

        }
        return new ArrayList<>(rs);
    }

    public Sale _sale() {
        return new SaleDAO().get(" and id=" + this.saleId, Sale.class, null).get();
    }

    public Brand _brand() {
        return new BrandDAO().get(" and id=" + this.brandId, Brand.class, null).get();
    }

    public Model _model() {
        return new ModelDAO().get(" and id=" + this.modelId, Model.class, null).get();
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        if (!super.equals(o)) return false;
        Phone phone = (Phone) o;
        return Objects.equals(capId, phone.capId);
    }

    @Override
    public int hashCode() {
        return Objects.hash(super.hashCode(), capId);
    }
}
