package vn.edu.hcmuaf.fit.controller.web.user;

import com.amazonaws.services.dynamodbv2.xspec.S;
import vn.edu.hcmuaf.fit.api.cer.CerDAO;
import vn.edu.hcmuaf.fit.api.cer.Certificate;
import vn.edu.hcmuaf.fit.config.logs.LogDAO;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.api.users.UserDAO;
import vn.edu.hcmuaf.fit.until.CookieUntil;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

@WebServlet(urlPatterns = {"/user-profile"})
public class UserController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        new LogDAO().saveLogInfo(request, " Vào trang user", UserController.class);

        User u = (User) SessionUntil.get(request, Variable.Global.USER.toString());
        if (u != null) {
            Optional<Certificate> certificate = CerDAO.getInstance().getCer(" and status ='SELECTED' and userId  = " + u.getId());
            if (certificate.isPresent()) {

                if (certificate.get().getEndDate().before(
                        new Timestamp(System.currentTimeMillis())) && certificate.get().getStatus().equals("SELECTED")) {
                    CerDAO.getInstance().update(" update certificates set status = 'EXPIRED' where id = " + certificate.get().getId(), null);
                }
            }
        }
        request.getRequestDispatcher("/views/web/user.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User u = (User) SessionUntil.get(request, Variable.Global.USER.toString());
        String name = request.getParameter("name");
        String gender = request.getParameter("gender");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String birtDay = request.getParameter("birthD");
        String provinceId = request.getParameter("ProvinceID");
        String wardCode = request.getParameter("WardCode");
        String districId = request.getParameter("DistrictID");

        List<String> errors = new ArrayList<>();

        if (UserDAO.getInstance().hasPhone2(phone, u.getId())) {
            errors.add("sdt đã tồn tại vui lòng nhập sdt khác");
        }
        if (UserDAO.getInstance().hasEmail2(email, u.getId())) {
            errors.add("email đã tồn tại vui lòng nhập email khác");
        }
        if (!UserDAO.getInstance().hasPhone2(phone, u.getId()) && !new UserDAO().hasEmail2(email, u.getId())) {

            u.setBirthD(Timestamp.valueOf(birtDay + " 00:00:00"));
            u.setProvinceID(Integer.parseInt(provinceId));
            u.setDistrictID(Integer.parseInt(districId));
            u.setWardCode(wardCode);
            u.setName(name);
            u.setGender(Boolean.parseBoolean(gender));
            u.setEmail(email);
            u.setPhone(phone);
            u.setAddress(address);
            UserDAO.getInstance().update(u);
            if (UserDAO.getInstance().update(u)) {
                SessionUntil.set(request, "type", "success");
                SessionUntil.set(request, "message", "Đã cập nhật thành công");
                SessionUntil.set(request, Variable.Global.USER.toString(), u);
                CookieUntil.add("tinh", u.getProvinceID() + "", 3, response);
                CookieUntil.add("huyen", u.getDistrictID() + "", 3, response);
                CookieUntil.add("xa", u.getWardCode(), 3, response);

            }
        }
        if (errors.isEmpty()) {
            response.sendRedirect("/user-profile");
        } else {
            request.setAttribute("errors", errors);
            request.getRequestDispatcher("/views/web/user.jsp#panel21").forward(request, response);
        }


    }
}
