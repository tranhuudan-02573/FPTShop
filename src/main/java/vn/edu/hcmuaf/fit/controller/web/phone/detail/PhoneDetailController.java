package vn.edu.hcmuaf.fit.controller.web.phone.detail;

import vn.edu.hcmuaf.fit.common.VerifyRecaptcha;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.dao.impl.*;
import vn.edu.hcmuaf.fit.model.phone.Phone;
import vn.edu.hcmuaf.fit.model.phone.PhoneCap;
import vn.edu.hcmuaf.fit.model.review.Review;
import vn.edu.hcmuaf.fit.model.user.Customer;
import vn.edu.hcmuaf.fit.model.user.User;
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
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        String capId = request.getParameter("capId");

        String pagination = request.getParameter("page");
        int paginationnum = 1;
        if (pagination != null) {
            paginationnum = Integer.parseInt(pagination) - 1;
        }
        String star = request.getParameter("star");
        Phone phone = new PhoneDAO().get("and id  = " + id, Phone.class, null).get();
        PhoneCap phoneCap = new PhoneCapDAO().list("and phoneId = " + id, PhoneCap.class, null, null, null, null).get(0);
        if (capId != null) {
            phoneCap = new PhoneCapDAO().get("and capId = " + capId + " and phoneId = " + id, PhoneCap.class, null).get();
        }

        request.setAttribute("phoneCap", phoneCap);
        String bought = request.getParameter("bought");
        String ss = " and phoneId =" +
                phone.getId();
        if (star != null) {
            if (Integer.parseInt(star) != 0)
                ss += " and star = " + star;
            request.setAttribute("star", star);
        }
        if (bought != null) {

        }
        String ss2 = " and phoneId =" +
                phone.getId();
        String key = request.getParameter("key");
        if (key != null) {
            ss2 += " and content like '%" + key + "%'";
            request.setAttribute("key", key);
        }

        List<Review> reviews = new AbstractDAO<Review>("reviews").list0(ss, Review.class, null, null, null, null, 3, paginationnum * 3);

        List<Review> reviews2 = new AbstractDAO<Review>("reviews").list0(ss, Review.class, null, null, null, null, null, null);


        double s = reviews2.size();
        double total = s / 3;

        if (Math.floor(total) != Math.ceil(total)) total = Math.ceil(total);


        String colorId = request.getParameter("colorId");
        if (colorId != null)
            request.setAttribute("colorId", colorId);
        String num = request.getParameter("num");
        if (num != null)
            request.setAttribute("num", num);
        request.setAttribute("paginationnum", paginationnum + 1);
        request.setAttribute("total", total);
        request.setAttribute("review", reviews);
        request.setAttribute("phone", phone);

        request.getRequestDispatcher("/views/web/product.jsp").forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
// get reCAPTCHA request param

        String gRecaptchaResponse = request
                .getParameter("g-recaptcha-response");
        System.out.println(gRecaptchaResponse);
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
                    RequestDispatcher rd = getServletContext().getRequestDispatcher(
                            "/views/web/product.html");
                    PrintWriter out = response.getWriter();
                    out.println("<font color=red>You missed the Captcha.</font>");
                    rd.include(request, response);
                }
            }
        }
        response.sendRedirect("/phone-detail?page=1&page2=1&id=" + phoneId);


    }


}
