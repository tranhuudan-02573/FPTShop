package vn.edu.hcmuaf.fit.controller.admin.user;

import org.mindrot.jbcrypt.BCrypt;
import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;
import vn.edu.hcmuaf.fit.until.CookieUntil;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(urlPatterns = {"/admin/info/change-pass"})
public class ChangePassAdmin extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    request.getRequestDispatcher("/views/admin/changepass.jsp").forward(request,response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User u = (User) SessionUntil.get(request, Variable.Global.ADMIN.toString());
        String passOld = request.getParameter("pass-old");
        String passN = request.getParameter("pass-new");
        List<String> errors = new ArrayList<>();
        if (new UserDAO().checkPass(u, passOld)) {
            if (!new UserDAO().checkPass(u, passN)) {
                new UserDAO().updatePass(u, BCrypt.hashpw(passN, BCrypt.gensalt(10)));
                SessionUntil.set(request, "type", "success");
                SessionUntil.set(request, "message", "Đổi mật khẩu thành công");
                SessionUntil.set(request, "ADMIN", u);
                new LogDAO().saveLogInfoAdmin(request, "Đổi mật khẩu thành công", ChangePassAdmin.class);
                if (CookieUntil.get("password2", request) != null)
                    CookieUntil.add("password2", passN, 3, response);


            } else {
                errors.add("Mật khẩu mới không được trùng với mật khẩu cũ");
                new LogDAO().saveLogInfoAdmin(request, "Mật khẩu mới không được trùng với mật khẩu cũ", ChangePassAdmin.class);
                request.setAttribute("password", passOld);
            }
        } else {
            errors.add("Mật khẩu cũ không đúng");
            new LogDAO().saveLogInfoAdmin(request, "Đổi mật khẩu thất bại", ChangePassAdmin.class);
        }
        if (errors.isEmpty()) {
            response.sendRedirect("/admin/info/change-pass");
        } else {
            request.setAttribute("errors2", errors);
            request.getRequestDispatcher("/views/admin/changepass.jsp").forward(request, response);
        }

    }
}
