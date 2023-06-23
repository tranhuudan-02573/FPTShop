package vn.edu.hcmuaf.fit.controller.web.user;

import org.mindrot.jbcrypt.BCrypt;
import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.controller.api.confirmationtoken.ConfirmationToken;
import vn.edu.hcmuaf.fit.controller.api.confirmationtoken.ConfirmationTokenDAO;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;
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

@WebServlet(value = "/reset-pass")
public class ResetPass extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        new LogDAO().saveLogInfo(request,"Vào trang reset pass", ResetPass.class);
        request.getRequestDispatcher("/views/web/resetpass.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String pass = request.getParameter("pass");
        System.out.println(pass);
        System.out.println(BCrypt.hashpw(pass, BCrypt.gensalt(10)));
        List<String> errors = new ArrayList<>();
        if (new UserDAO().hasEmail(email)) {
            User user = new UserDAO().get(" and email = '" + email + "'", User.class, null).get();
            String code = UUID.randomUUID().toString();
            MailVerify.send2(email, user.getName(), BCrypt.hashpw(pass, BCrypt.gensalt(10)), code);

            ConfirmationToken code1 = new ConfirmationToken();
            code1.setToken(code);
            code1.setUserId(user.getId());
            code1.setMethod("reset-pass");
            new ConfirmationTokenDAO().save(code1);
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "Kiểm tra email để xác nhận đổi mật khẩu");
            new LogDAO().saveLogInfo(request,"Đã gửi email đổi mật khẩu", ResetPass.class);
        } else {
            errors.add("Email không tồn tại");


        }

        if (errors.isEmpty()) {
            response.sendRedirect("/home#show");
        } else {
            request.setAttribute("errors", errors);
            request.getRequestDispatcher("/views/web/resetpass.jsp").forward(request, response);
        }

    }
}
