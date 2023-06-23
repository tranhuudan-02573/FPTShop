package vn.edu.hcmuaf.fit.controller.web.phone;

import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.common.VerifyRecaptcha;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.controller.api.customer.Customer;
import vn.edu.hcmuaf.fit.controller.api.customer.CustomerDAO;
import vn.edu.hcmuaf.fit.controller.api.phones.Phone;
import vn.edu.hcmuaf.fit.controller.api.phones.PhoneDAO;
import vn.edu.hcmuaf.fit.controller.api.reviews.Review;
import vn.edu.hcmuaf.fit.controller.api.reviews.ReviewDAO;
import vn.edu.hcmuaf.fit.controller.api.users.User;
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
        new LogDAO().saveLogInfo(request, "Vào trang Phone Detail", PhoneDetailController.class);
        Statics.visits.putIfAbsent("Trang chi tiết", Statics.visits.getOrDefault("Trang chi tiết", 0) + 1);
        String id = request.getParameter("id");
        String capId = request.getParameter("capId");
        String colorId = request.getParameter("colorId");
        Phone phone = new PhoneDAO().get(" and enable is true and (isDelete is false or isDelete is not null) and id  = " + id, Phone.class, null).get();
        phone.setCapId(capId);
        phone.setColorId(colorId);

        request.setAttribute("phone", phone);
        request.getRequestDispatcher("/views/web/product.jsp").forward(request, response);
    }



}
