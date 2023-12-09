package vn.edu.hcmuaf.fit.api.users;

import eu.bitwalker.useragentutils.OperatingSystem;
import eu.bitwalker.useragentutils.UserAgent;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import vn.edu.hcmuaf.fit.api.cartItems.CartItem;
import vn.edu.hcmuaf.fit.api.cartItems.CartItemDAO;
import vn.edu.hcmuaf.fit.api.cartItems.Carts;
import vn.edu.hcmuaf.fit.api.cer.CerDAO;
import vn.edu.hcmuaf.fit.api.cer.Certificate;
import vn.edu.hcmuaf.fit.api.historyLogin.HistoryDAO;
import vn.edu.hcmuaf.fit.api.historyLogin.HistoryLogin;
import vn.edu.hcmuaf.fit.api.orderDetail.OrderDetail;
import vn.edu.hcmuaf.fit.api.orders.Order;
import vn.edu.hcmuaf.fit.api.orders.OrderDAO;
import vn.edu.hcmuaf.fit.api.permissionAction.PermissionAction;
import vn.edu.hcmuaf.fit.api.permissionAction.PermissionActionDAO;
import vn.edu.hcmuaf.fit.api.phones.Phone;
import vn.edu.hcmuaf.fit.api.phones.PhoneDAO;
import vn.edu.hcmuaf.fit.api.reviews.Review;
import vn.edu.hcmuaf.fit.api.reviews.ReviewDAO;
import vn.edu.hcmuaf.fit.api.socialAccount.SocialAccount;
import vn.edu.hcmuaf.fit.api.socialAccount.SocialAccountDAO;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.helper.Statics;
import vn.edu.hcmuaf.fit.until.RequestUtil;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSessionBindingEvent;
import javax.servlet.http.HttpSessionBindingListener;
import java.io.Serializable;
import java.sql.Timestamp;
import java.util.List;
import java.util.Optional;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class User implements Serializable, HttpSessionBindingListener {
    private Integer id;
    private Timestamp created_at;
    private Timestamp updated_at;
    private String name;
    private String password;
    private Boolean isDelete;
    private Integer restored_by;
    private Boolean enable;
    private Timestamp restored_at;
    private String avatar;
    private String phone;
    private String address;
    private boolean gender;
    private boolean active;
    private String email;
    private Boolean method_pass;
    private String permission;
    private Timestamp birthD;
    private Integer provinceID;
    private Integer districtID;
    private String wardCode;
    private Timestamp deleted_at;
    private Integer deleted_by;


    public User _deleteBy() {
        return new UserDAO().get(" and id=" + this.deleted_by, User.class, null).orElse(null);
    }


    public PermissionAction get(String v) {
        List<PermissionAction> acs = _actions();
        for (PermissionAction a : acs) {
            if (a._action().getCode().equals(v)) return a;
        }
        return null;

    }

    public List<SocialAccount> _socialAccount() {
        return new SocialAccountDAO().list(" and userId =" + this.id, SocialAccount.class, null, null, null, null);
    }

    public static void main(String[] args) {
        System.out.println(new SocialAccountDAO().list(" and userId =72", SocialAccount.class, null, null, null, null));
    }

    //    public State _userState() {
//        return new StateDAO().get(" and id=" + this.user_stateId, State.class, null).get();
//    }
    public List<Order> tranning() {

        List<Order> os = OrderDAO.getInstance().list(" and userId= " + this.id + " and status='đang vận chuyển'", Order.class, null, null, null, null);
        return os;

    }

    public Timestamp nearTran() {
        Order order = OrderDAO.getInstance().get("and  userId =" + this.id + " and status='đã vận chuyển' order by updated_at desc limit 1", Order.class, null).orElse(null);
        return (order != null) ? order.getUpdated_at() : null;
    }

    public List<PermissionAction> _actions() {
        return PermissionActionDAO.getInstance().list(" and userId =" + this.id, PermissionAction.class, null, null, null, null);
    }

    public boolean isBuy(int id) {
        Optional<Order> or = OrderDAO.getInstance().get(" and userId =" + this.id, Order.class, null);
        if (or.isPresent()) {
            List<OrderDetail> od = or.get()._orderDetails();
            for (OrderDetail o : od) {
                if (o.getPhoneId() == id) return true;
            }
        }
        return false;
    }

    public Timestamp nearBuy() {
        Order order = OrderDAO.getInstance().get("  and userId =" + this.id + " order by created_at desc limit 1", Order.class, null).orElse(null);

        return (order != null) ? order.getCreated_at() : null;
    }


    public Timestamp nearWish() {
        CartItem order = new CartItemDAO().get("and isSave =true   and userId =" + this.id + " order by created_at desc limit 1", CartItem.class, null).orElse(null);
        return (order != null) ? order.getCreated_at() : null;
    }

    public Timestamp nearLogin() {
        HistoryLogin historyLogin = new HistoryDAO().get(" and userId = " + this.id + " and updated_at is null order by created_at desc limit 1", HistoryLogin.class, null).orElse(null);

        return (historyLogin != null) ? historyLogin.getCreated_at() : null;
    }

    public List<Review> _reviews() {
        return ReviewDAO.getInstance().list(" and userId =" + this.id, Review.class, null, null, null, null);
    }

    public List<Phone> _phones() {
        return PhoneDAO.getInstance().list(" and userId =" + this.id, Phone.class, null, null, null, null);
    }

    public List<Certificate> _certificates() {
        return CerDAO.getInstance().list(" and userId =" + this.id, Certificate.class, null, null, null, null);
    }

    public Certificate _certificate() {
        return CerDAO.getInstance().get(" and userId =" + this.id + " and staus ='đang hoạt động'", Certificate.class, null).orElse(null);
    }

    public List<Order> _orders() {
        return OrderDAO.getInstance().list(" and userId = " + this.id, Order.class, null, null, null, null);
    }

    public List<CartItem> _carts() {
        return new CartItemDAO().list("and userId =" + this.id, CartItem.class, null, null, null, null);
    }

    public List<HistoryLogin> _historyLogin() {
        return new HistoryDAO().list(" and userId =" + this.id + " and updated_at is null", HistoryLogin.class, null, null, null, null);
    }

    @Override
    public void valueBound(HttpSessionBindingEvent event) {
        String attributeName = event.getName();
        User user = (User) event.getValue();
        if (attributeName.equals(Variable.Global.USER.toString())) {
            Carts cart = (Carts) event.getSession().getAttribute(Variable.Global.CART.toString());
            event.getSession().setAttribute(Variable.Global.CART.toString(), cart.merge(user._carts()));

        } else if (attributeName.equals("ADMIN")) {
            Statics.adminO.add(((User) event.getValue()).getId());
            HttpServletRequest request = RequestUtil.getRequest();
            if (request != null) {
                String userAgentString = request.getHeader("User-Agent");
                UserAgent userAgent = UserAgent.parseUserAgentString(userAgentString);
                OperatingSystem os = userAgent.getOperatingSystem();//getName
                String browser = userAgent.getBrowser().getName();//
                String clientIpAddress = request.getRemoteAddr();//

                HistoryLogin historyLogin = new HistoryLogin();

                historyLogin.setBrowser(browser);
                historyLogin.setUserId(user.getId());
                historyLogin.setIp(clientIpAddress);
                historyLogin.setDevice(os.getName());
                historyLogin.setUserAgent(userAgentString);
                int id = new HistoryDAO().save(historyLogin);
            }
        }
    }

    @Override
    public void valueUnbound(HttpSessionBindingEvent event) {
        String attributeName = event.getName();
        User user = (User) event.getValue();
        if (attributeName.equals(Variable.Global.USER.toString())) {
            Carts cart = (Carts) event.getSession().getAttribute(Variable.Global.CART.toString());

            List<CartItem> cartItems = cart.getCartItems();

            boolean check = new CartItemDAO().deleteAll(user);
            if (check) {
                for (CartItem c : cartItems) {
                    c.setUserId(user.getId());
                    new CartItemDAO().save(c);
                }
            }
            event.getSession().setAttribute(Variable.Global.CART.toString(), new Carts());
        }
        if (attributeName.equals("ADMIN")) {
            Statics.adminO.remove(((User) event.getValue()).getId());
            HistoryLogin historyLogin = new HistoryDAO().get(" and userId=" + user.getId() + " and updated_at is null", HistoryLogin.class, null).orElse(null);
            if (historyLogin != null) new HistoryDAO().updateOut(historyLogin);

        }
    }
}