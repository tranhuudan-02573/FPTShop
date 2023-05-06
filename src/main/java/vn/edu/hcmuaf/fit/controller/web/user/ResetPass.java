package vn.edu.hcmuaf.fit.controller.web.user;

import vn.edu.hcmuaf.fit.controller.api.confirmationtoken.ConfirmationToken;
import vn.edu.hcmuaf.fit.controller.api.confirmationtoken.ConfirmationTokenDAO;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;
import vn.edu.hcmuaf.fit.helper.MailVerify;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.UUID;

@WebServlet(value = "/reset-pass")
public class ResetPass extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        request.getRequestDispatcher("/views/web/resetpass.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String email = request.getParameter("email");
//        String pass = request.getParameter("pass");

        if (new UserDAO().hasEmail(email)) {
            User user = new UserDAO().get(" and email = '" + email + "'", User.class, null).get();
            String code = UUID.randomUUID().toString();
            MailVerify.send2(email, user.getName(), user.getEmail(), code);
//            BCrypt.hashpw(pass, BCrypt.gensalt(10))
            ConfirmationToken code1 = new ConfirmationToken();
            code1.setToken(code);
            code1.setUserId(user.getId());
            code1.setMethod("reset-pass");
            new ConfirmationTokenDAO().save(code1);
            SessionUntil.set(request, "MAIL", email);
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "kiem tra mail cua ban");
        } else {
            SessionUntil.set(request, "type", "error");
            SessionUntil.set(request, "message", "email ko ton tai");
            response.sendRedirect("/reset-pass");

        }
        response.sendRedirect("/views/web/signup.jsp");
    }
}
