package vn.edu.hcmuaf.fit.controller.admin.user;

import org.mindrot.jbcrypt.BCrypt;
import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.controller.api.confirmationtoken.ConfirmationToken;
import vn.edu.hcmuaf.fit.controller.api.confirmationtoken.ConfirmationTokenDAO;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;
import vn.edu.hcmuaf.fit.helper.MailVerify;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

@WebServlet(urlPatterns = {"/forgot-pass/admin"})
public class ForgotPass extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        User user = (User) SessionUntil.get(request, "ADMIN");
        if (user != null)
            response.sendRedirect("/admin/home");
        else
            request.getRequestDispatcher("/views/admin/forgot-pass.jsp").forward(request, response);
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
            new LogDAO().saveLogInfoAdmin(request,"Nhận email xác nhận quên mật khẩu", ForgotPass.class);
        } else {
            errors.add("Email không tồn tại");
            new LogDAO().saveLogInfoAdmin(request,"Email xác nhận không tồn tại", ForgotPass.class);

        }

        if (errors.isEmpty()) {
            response.sendRedirect("/login/admin");
        } else {
            request.setAttribute("errors", errors);
            request.getRequestDispatcher("/views/admin/forgot-pass.jsp").forward(request, response);
        }

    }
}
