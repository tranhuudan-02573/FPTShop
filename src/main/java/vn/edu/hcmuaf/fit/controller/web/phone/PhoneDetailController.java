package vn.edu.hcmuaf.fit.controller.web.phone;

import vn.edu.hcmuaf.fit.common.VerifyRecaptcha;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.controller.api.customer.Customer;
import vn.edu.hcmuaf.fit.controller.api.customer.CustomerDAO;
import vn.edu.hcmuaf.fit.controller.api.phoneCap.PhoneCap;
import vn.edu.hcmuaf.fit.controller.api.phoneCap.PhoneCapDAO;
import vn.edu.hcmuaf.fit.controller.api.phones.Phone;
import vn.edu.hcmuaf.fit.controller.api.phones.PhoneDAO;
import vn.edu.hcmuaf.fit.controller.api.reviews.Review;
import vn.edu.hcmuaf.fit.controller.api.reviews.ReviewDAO;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.dao.impl.LogDAO;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet(urlPatterns = {"/phone-detail"})
public class PhoneDetailController extends HttpServlet {


    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Đoạn mã của bạn

        String id = request.getParameter("id");
        String capId = request.getParameter("capId");
        String pagination = request.getParameter("page");
        System.out.println(id);
        Phone phone = new PhoneDAO().get("and id  = " + id, Phone.class, null).get();
        if (capId != null)
            phone.setPhoneCap(new PhoneCapDAO().get("and capId = " + capId + " and phoneId = " + id, PhoneCap.class, null).get());
        int paginationnum = 0;
        if (pagination != null) {
            paginationnum = Integer.parseInt(pagination) - 1;
        }
//        String

        List<Review> reviews =
                new ReviewDAO().list0(" and phoneId =" + id, Review.class, null, null, null, "created_at desc", 3, paginationnum * 3);

        List<Review> reviews2 =
                new ReviewDAO().list0(" and phoneId =" + id, Review.class, null, null, null, null, null, null);
        int s = reviews2.size();
        double total = s / 3;

        if (Math.floor(total) != Math.ceil(total)) total = Math.ceil(total);
        request.setAttribute("paginationnum", paginationnum + 1);
        request.setAttribute("total", total);
        request.setAttribute("review", reviews);
        request.setAttribute("phone", phone);
        request.getRequestDispatcher("/views/web/product.jsp").forward(request, response);
    }


//    star = request.getParameter("star");

//        String bought = request.getParameter("bought");

    //        if (star != null) {
//            if (Integer.parseInt(star) != 0)
//                ss += " and star = " + star;
//            request.setAttribute("star", star);
//        }
//        String ss2 = " and phoneId =" +
//                phone.getId();
//        String key = request.getParameter("key");
//        if (key != null) {
//            ss2 += " and content like '%" + key + "%'";
//            request.setAttribute("key", key);
//        }

    @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
// get reCAPTCHA request param

        String gRecaptchaResponse = request.getParameter("g-recaptcha-response");
        boolean verify = VerifyRecaptcha.verify(gRecaptchaResponse);
        User user = (User) SessionUntil.get(request, Variable.Global.USER.toString());

        String action = request.getParameter("action");
        String phoneId = request.getParameter("phoneId");

        if (user != null) {
            if (action.equals("review")) {
                String content = request.getParameter("content");
                Review r = new Review();
                r.setUserId(user.getId());
                r.setPhoneId(Integer.parseInt(phoneId));
                r.setContent(content);
                String star = request.getParameter("star");
//                r.setQuestion(false);
//                r.setReply(false);
                r.setStar(Integer.parseInt(star));
                new LogDAO().saveLogALERT((User) SessionUntil.get(request, "USER"), PhoneDetailController.class, r, request, new ReviewDAO());
                new ReviewDAO().save(r);
                SessionUntil.set(request, Variable.Global.TYPE.toString(), "success");
                SessionUntil.set(request, Variable.Global.MESSAGE.toString(), "da them thanh cong review");
            }
        } else {
            if (action.equals("delete")) {
                SessionUntil.set(request, Variable.Global.TYPE.toString(), "error");
                SessionUntil.set(request, Variable.Global.MESSAGE.toString(), "ko the xoa");
            }
            if (action.equals("review")) {
                if (verify) {


                    String content = request.getParameter("content");
                    Review r = new Review();

                    String name = request.getParameter("name");
                    String phone = request.getParameter("phone");
                    String email = request.getParameter("email");
                    Customer customer = new Customer();
                    customer.setPhone(phone);
                    customer.setEmail(email);
                    customer.setName(name);
                    int id = new CustomerDAO().save(customer);
//                    r.setCustomerId(id);
                    r.setPhoneId(Integer.parseInt(phoneId));
                    r.setContent(content);
                    String star = request.getParameter("star");
//                    r.setQuestion(false);
//                    r.setReply(false);
                    r.setStar(Integer.parseInt(star));

                    new ReviewDAO().save(r);
                    SessionUntil.set(request, Variable.Global.TYPE.toString(), "success");
                    SessionUntil.set(request, Variable.Global.MESSAGE.toString(), "da them thanh cong review");
                } else {
                    RequestDispatcher rd = getServletContext().getRequestDispatcher("/views/web/product.html");
                    PrintWriter out = response.getWriter();
                    out.println("<font color=red>You missed the Captcha.</font>");
                    rd.include(request, response);
                }
            }
        }
        response.sendRedirect("/phone-detail?page=1&page2=1&id=" + phoneId);


    }


}
