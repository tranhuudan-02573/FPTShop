package vn.edu.hcmuaf.fit.controller.user;

import org.mindrot.jbcrypt.BCrypt;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.dao.impl.UserDAO;
import vn.edu.hcmuaf.fit.model.user.User;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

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
        Map<String, String> map = new HashMap<>();
        String page = "";
        if (new UserDAO().checkPass(u, passOld)) {
            if (!new UserDAO().checkPass(u, passN)) {
                new UserDAO().updatePass(u, BCrypt.hashpw(passN, BCrypt.gensalt(10)));
                SessionUntil.set(request, "USER", new UserDAO().get(" and id=" + u.getId(), User.class, null).get());
                SessionUntil.set(request, "type", "success");
                SessionUntil.set(request, "message", "đã cập nhật thành công");


            } else {
//                SessionUntil.set(request, "type", "error");
//                SessionUntil.set(request, "message", "mat khau moi khong dc trung mat khau cu");
                map.put("mật khẩu mới", " này" + passN + " trùng với mật khẩu cũ");

//                page = "/user-profile";
            }
        } else {
//            SessionUntil.set(request, "type", "error");
//            SessionUntil.set(request, "message", "mat khau cu ko dung");
            map.put("mật kẩu cũ", " này :" + passOld + "không đúng");
//            page = "/user-profile";
        }
        SessionUntil.set(request, "error", map);

        if (map.isEmpty()) {
            if (log == null)
                page = "/logout";
            else
                page = "/user-profile";
        } else {
            page = "/user-profile";
        }


        response.sendRedirect(page);

    }
}
