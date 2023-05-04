package vn.edu.hcmuaf.fit.controller.web.user;

import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.controller.api.socialAccount.SocialAccountDAO;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;
import vn.edu.hcmuaf.fit.controller.api.socialAccount.SocialAccount;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@WebServlet(urlPatterns = {"/signup-google"})
public class SignUp extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = (int) SessionUntil.get(request, "GOOGLE");
        SocialAccount socialAccount = new SocialAccountDAO().get(" and id=" + id, SocialAccount.class, null).orElse(null);
        request.setAttribute("user", socialAccount);
        request.getRequestDispatcher("/views/web/signin.jsp").forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String numberPhone = request.getParameter("phone");
        String address = request.getParameter("address");
        int id = Integer.parseInt(request.getParameter("id"));
        Map<String, String> map = new HashMap<>();
        String page = "";
        int idG = (int) SessionUntil.get(request, "GOOGLE");
        SocialAccount socialAccount = new SocialAccountDAO().get(" and id=" + id, SocialAccount.class, null).orElse(null);

        if (socialAccount != null) {

            if (idG == id) {
                if (!(new UserDAO().hasPhone(numberPhone))) {
                    socialAccount._user().setPhone(numberPhone);
                    socialAccount._user().setAddress(address);
                    socialAccount.setActive(true);
                    new UserDAO().update(socialAccount._user());
                    new SocialAccountDAO().update(socialAccount);
                    SessionUntil.delItem(request, "GOOGLE");
                    SessionUntil.set(request, Variable.Global.USER.toString(), socialAccount._user());
                    SessionUntil.set(request, "type", "success");
                    SessionUntil.set(request, "message", " dang nhap thanh cong");
                    page = "/home?page=1&different=moi";
                } else {
                    map.put("phone", "sdt đã tồn tại vui lòng nhập sdt khác");
                    page = "/signup-google";
                }
            } else {
                SessionUntil.set(request, "message", "lỗi email");
                SessionUntil.set(request, "type", "error");
            }
        } else {
            SessionUntil.set(request, "message", "ko tim thay token");
            SessionUntil.set(request, "type", "error");
        }


        if (!map.isEmpty()) {
            SessionUntil.set(request, "error", map);
            page = "/home?page=1&different=moi";
        } else {
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "dang nhap thanh cong");
            page = "/user-profile";
        }
        response.sendRedirect(page);
    }
}
