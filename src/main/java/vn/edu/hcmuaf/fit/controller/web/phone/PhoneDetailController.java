package vn.edu.hcmuaf.fit.controller.web.phone;

import vn.edu.hcmuaf.fit.config.logs.LogDAO;
import vn.edu.hcmuaf.fit.config.captcha.VerifyRecaptcha;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.api.customer.Customer;
import vn.edu.hcmuaf.fit.api.customer.CustomerDAO;
import vn.edu.hcmuaf.fit.api.phones.Phone;
import vn.edu.hcmuaf.fit.api.phones.PhoneDAO;
import vn.edu.hcmuaf.fit.api.reviews.Review;
import vn.edu.hcmuaf.fit.api.reviews.ReviewDAO;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.helper.Statics;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet(urlPatterns = {"/phone-detail"})
public class PhoneDetailController extends HttpServlet {


    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Đoạn mã của bạn
          LogDAO.getInstance()
                  .saveLogInfo(request, "Vào trang Detail", PhoneDetailController.class);
        Statics.visits.putIfAbsent("Trang chi tiết", Statics.visits.getOrDefault("Trang chi tiết", 0) + 1);
        String id = request.getParameter("id");
        String capId = request.getParameter("capId");
        String colorId = request.getParameter("colorId");
        Phone phone =   PhoneDAO.getInstance()
                .get(" and enable is true and (isDelete is false or isDelete is not null) and id  = " + id, Phone.class, null).get();
        phone.setCapId(capId);
        phone.setColorId(colorId);

        request.setAttribute("phone", phone);
        request.getRequestDispatcher("/views/web/product.jsp").forward(request, response);
    }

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
                  ReviewDAO.getInstance()
                          .save(r);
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
                    int id = CustomerDAO.getInstance().save(customer);
//                    r.setCustomerId(id);
                    r.setPhoneId(Integer.parseInt(phoneId));
                    r.setContent(content);
                    String star = request.getParameter("star");
//                    r.setQuestion(false);
//                    r.setReply(false);
                    r.setStar(Integer.parseInt(star));

                    ReviewDAO.getInstance
                            ().save(r);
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
