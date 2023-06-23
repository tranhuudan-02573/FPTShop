package vn.edu.hcmuaf.fit.controller.admin.user;

import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.controller.api.transport.TransportDAO;
import vn.edu.hcmuaf.fit.controller.api.transport.TransportModel;
import vn.edu.hcmuaf.fit.until.SessionUntil;
import vn.edu.hcmuaf.fit.until.TranportUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(urlPatterns = {"/admin/info/transport/change-pass"})
public class ChangePassTran extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        request.getRequestDispatcher("/views/admin/changepassTran.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        TransportModel u = new TransportDAO().get(" and active is true", TransportModel.class, null).get();

        String passOld = request.getParameter("pass-old");
        String passN = request.getParameter("pass-new");
        String passN2 = request.getParameter("repass-new");
        List<String> errors = new ArrayList<>();
        if (u.getPass().equals(passOld)) {
            if (!u.getPass().equals(passN)) {
                u.setPass(passN);
                new TransportDAO().changePass(u);
                TranportUntil.changePass(passOld, passN, passN2);
                SessionUntil.set(request, "type", "success");
                SessionUntil.set(request, "message", "Đổi mật khẩu thành công");
                new LogDAO().saveLogInfoAdmin(request, "Đổi mật khẩu thành công", ChangePassTran.class);


            } else {
                errors.add("Mật khẩu mới không được trùng với mật khẩu cũ");
                new LogDAO().saveLogInfoAdmin(request, "Mật khẩu mới không được trùng với mật khẩu cũ", ChangePassTran.class);
                request.setAttribute("password", passOld);
            }
        } else {
            errors.add("Mật khẩu cũ không đúng");
            new LogDAO().saveLogInfoAdmin(request, "Đổi mật khẩu thất bại", ChangePassTran.class);
        }
        if (errors.isEmpty()) {
            response.sendRedirect("/admin/info/transport/change-pass");
        } else {
            request.setAttribute("errors2", errors);
            request.getRequestDispatcher("/views/admin/changepassTran.jsp").forward(request, response);
        }

    }
}
