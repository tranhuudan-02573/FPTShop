package vn.edu.hcmuaf.fit.controller.web.user;

import vn.edu.hcmuaf.fit.config.logs.LogDAO;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.api.confirmationtoken.ConfirmationToken;
import vn.edu.hcmuaf.fit.api.confirmationtoken.ConfirmationTokenDAO;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.api.users.UserDAO;
import vn.edu.hcmuaf.fit.helper.MailVerify;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

@WebServlet(name = "register", value = "/register")
public class Register extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        new LogDAO().saveLogInfo(request, " Vào trang đăng ký", Register.class);
        User user = (User) SessionUntil.get(request, "USER");
        if (user != null) {
            SessionUntil.delItem(request, Variable.Global.USER.toString());
        }
        request.getRequestDispatcher("/views/web/signup.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        List<String> errors = new ArrayList<>();
        String address = request.getParameter("address");
        String email = request.getParameter("email");
        String userName = request.getParameter("name");
        String numberPhone = request.getParameter("phone");
        String pass = request.getParameter("pass");

        if (new UserDAO().hasPhone(numberPhone)) {
            request.setAttribute("name", userName);
            request.setAttribute("address", address);

            errors.add("sdt đã tồn tại vui lòng nhập sdt khác");
        }
        if (new UserDAO().hasEmail(email)) {
            request.setAttribute("name", userName);
            request.setAttribute("address", address);

            errors.add("email đã tồn tại vui lòng nhập email khác");
        }
        if (!new UserDAO().hasPhone(numberPhone) && new UserDAO().hasEmail(email))
            request.setAttribute("phone", numberPhone);
        if (new UserDAO().hasPhone(numberPhone) && !new UserDAO().hasEmail(email))
            request.setAttribute("email", email);
        if (!new UserDAO().hasPhone(numberPhone) && !new UserDAO().hasEmail(email)) {
            User user = new User();
            user.setName(userName);
            user.setPhone(numberPhone);
            user.setAddress(address);
            user.setEmail(email);
            user.setPassword(pass);
            user.setMethod_pass(true);
            user.setProvinceID(261);
            user.setDistrictID(3302);
            user.setWardCode("450708");
            int userID = new UserDAO().save(user);
            String code = UUID.randomUUID().toString();
            ConfirmationToken code1 = new ConfirmationToken();
            code1.setToken(code);
            code1.setUserId(userID);
            code1.setMethod("register");
            new ConfirmationTokenDAO().save(code1);
            MailVerify.send(email, userName, code);
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "Đăng ký thành công, vui lòng kiểm tra email để xác nhận tài khoản");
        }
        if (errors.isEmpty()) {
            response.sendRedirect("/home");
        } else {
            request.setAttribute("errors", errors);
            request.getRequestDispatcher("/views/web/signup.jsp").forward(request, response);
        }


    }

}
