package vn.edu.hcmuaf.fit.controller.web.user;

import org.mindrot.jbcrypt.BCrypt;
import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.constant.Variable;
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

@WebServlet(name = "ChangePass", value = "/change-pass")
public class ChangePass extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User u = (User) SessionUntil.get(request, Variable.Global.USER.toString());
        String passOld = request.getParameter("pass-old");
        String passN = request.getParameter("pass-new");
        String log = request.getParameter("log");
        String tab = request.getParameter("tab");
        List<String> errors = new ArrayList<>();
        if (new UserDAO().checkPass(u, passOld)) {
            if (!new UserDAO().checkPass(u, passN)) {
                new UserDAO().updatePass(u, BCrypt.hashpw(passN, BCrypt.gensalt(10)));
                SessionUntil.set(request, "type", "success");
                SessionUntil.set(request, "message", "Đổi mật khẩu thành công");
                new LogDAO().saveLogInfo(request, "mật khẩu đã được đổi thành công", ActiveEmail.class);
                SessionUntil.set(request, "USER", u);

                if (CookieUntil.get("password", request) != null)
                    CookieUntil.add("password", passN, 3, response);


            } else {
                new LogDAO().saveLogInfo(request, "Mật khẩu mới không được trùng với mật khẩu cũ", ActiveEmail.class);
                errors.add("Mật khẩu mới không được trùng với mật khẩu cũ");
                SessionUntil.set(request, "password", passOld);
                SessionUntil.set(request, "log", log);
            }
        } else {
            new LogDAO().saveLogInfo(request, "Mật khẩu cũ không đúng", ActiveEmail.class);
            errors.add("Mật khẩu cũ không đúng");
            SessionUntil.set(request, "log", log);
        }
        String page = "/user-profile";
        if (errors.isEmpty()) {
            SessionUntil.delItem(request, "password");
            SessionUntil.delItem(request, "log");
            if (log == null)
                page = "/logout";

        } else {
            SessionUntil.set(request, "errors2", errors);
        }
        response.sendRedirect(page + tab);

    }
}
