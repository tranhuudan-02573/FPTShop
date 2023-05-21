package vn.edu.hcmuaf.fit.controller.api.phones;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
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

import javax.servlet.http.HttpServletRequest;
import java.io.Serializable;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.sql.Timestamp;
import java.util.*;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Phone extends Base<Phone> implements Serializable {


    private String name;
    private Double avgstar;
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
    private Integer created_by;
    private Integer updated_by;
    private Boolean isNew;
    private Boolean isDelete;

    private Boolean enable;
    private Boolean installment;
    private Integer deleted_by;
    private Timestamp deleted_at;
    private Integer restored_by;
    private Timestamp restored_at;

    public User _deleteBy() {
        return new UserDAO().get(" and id=" + this.deleted_by, User.class, null).orElse(null);
    }


    public Integer getQuantity(HttpServletRequest request) {
        return new PhoneCapDAO().getQuantity(request, this.id, getPhoneCap().getCapId());
    }

//
//    private Brand brand;
//    private Model model;
//    private List<PhoneColor> colors;
//    private Sale sale;
//    private List<Image> images;
//    private List<Review> reviews;
//    private List<PhoneCap> caps;
//
//    public List<PhoneCap> getCaps() {
//        return _caps();
//    }
//
//    public Brand getBrand() {
//        return _brand();
//    }
//
//    public Model getModel() {
//        return _model();
//    }
//
//    public List<PhoneColor> getColors() {
//        return _colors();
//    }
//
//
//    public Sale getSale() {
//        return _sale();
//    }
//
//    public List<Image> getImages() {
//        return _images();
//    }
//
//    public List<Review> getReviews() {
//        return _reviews();
//    }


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
        return new ImageColorDAO().list(" and phone_colorId =" + phoneColorDefault().getId(), ImageColor.class, null, null, null, null);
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


    public List<PhoneCap> _caps() {
        return new PhoneCapDAO().list(" and phoneId =" + this.id, PhoneCap.class, null, null, null, null);
    }

    private PhoneCap phoneCapDefault() {
        return _caps().get(0);
    }

    private PhoneCap phoneCap;
    private PhoneColor phoneColor;

    public PhoneCap getPhoneCap() {
        if (phoneCap == null) return phoneCapDefault();
        return phoneCap;
    }

    public PhoneColor getPhoneColor() {
        if (phoneColor == null) return phoneColorDefault();
        return phoneColor;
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
        return Objects.equals(phoneCap, phone.phoneCap);
    }

    @Override
    public int hashCode() {
        return Objects.hash(super.hashCode(), phoneCap);
    }
}
