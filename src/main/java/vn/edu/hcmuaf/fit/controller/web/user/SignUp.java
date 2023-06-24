package vn.edu.hcmuaf.fit.controller.web.user;

import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.controller.api.agency.Agency;
import vn.edu.hcmuaf.fit.controller.api.agency.AgencyDAO;
import vn.edu.hcmuaf.fit.controller.api.socialAccount.SocialAccount;
import vn.edu.hcmuaf.fit.controller.api.socialAccount.SocialAccountDAO;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;
import vn.edu.hcmuaf.fit.until.CookieUntil;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(urlPatterns = {"/signup-google"})
public class SignUp extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        new LogDAO().saveLogInfo(request,"Vào trang signin", SignUp.class);
        Integer id = (Integer) request.getAttribute("id");
        request.setAttribute("id", id);

        request.getRequestDispatcher("/views/web/signin.jsp").forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String numberPhone = request.getParameter("phone");
        String id = request.getParameter("id");
        String address = request.getParameter("address");
        List<String> errors = new ArrayList<>();
        if (new UserDAO().hasPhone(numberPhone)) {
            new LogDAO().saveLogInfo(request,"Số điện thoại đã tồn tại", SignUp.class);
            errors.add("sdt đã tồn tại vui lòng nhập sdt khác");
        } else {
            SocialAccount socialAccount = new SocialAccountDAO().get(" and id=" + id, SocialAccount.class, null).orElse(null);
            if (socialAccount != null) {
                socialAccount.setActive(true);
                User user = socialAccount._user();
                user.setId(socialAccount.getUserId());
                user.setPhone(numberPhone);
                user.setAddress(address);
                new UserDAO().updateGG(user);
                new SocialAccountDAO().updateActive(socialAccount.getId());
                SessionUntil.set(request, Variable.Global.USER.toString(), user);
                Agency agency = new AgencyDAO().getMin(user.getProvinceID(), user.getDistrictID(), user.getWardCode());
                CookieUntil.add("tinh", agency.getProvinceID() + "", 3, response);
                CookieUntil.add("huyen", agency.getDistrictID() + "", 3, response);
                CookieUntil.add("xa", agency.getWardCode(), 3, response);
                SessionUntil.set(request, "type", "success");
                new LogDAO().saveLogInfo(request,"Đăng nhập thành công", SignUp.class);
                SessionUntil.set(request, "message", "Đăng nhập thành công");

            }
        }

        if (errors.isEmpty()) {

            response.sendRedirect("/user-profile#panel21");
        } else {
            request.setAttribute("errors", errors);
            request.setAttribute("address", address);
            request.setAttribute("id", id + "");
            request.getRequestDispatcher("/views/web/signin.jsp").forward(request, response);

        }
    }
}
