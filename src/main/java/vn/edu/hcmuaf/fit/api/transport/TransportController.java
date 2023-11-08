package vn.edu.hcmuaf.fit.api.transport;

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

@WebServlet(urlPatterns = {"/admin/transport/register"})
public class TransportController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String name = request.getParameter("name");
        String pass = request.getParameter("password");
        String email = request.getParameter("email");
        String repass = request.getParameter("repassword");
        System.out.println(name + pass + email + repass);
        List<String> errors = new ArrayList<>();
        Boolean b = TranportUntil.registerAccount(name, email, pass, repass);
        System.out.println(b);
        if (b) {
            TransportModel t = new TransportModel();
            t.setPass(pass);
            t.setEmail(email);
            t.setActive(false);
            new TransportDAO().save(t);
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "Đăng ký thành công");
        } else {
            errors.add("Email đã tồn tại");
        }

        if (!errors.isEmpty()) {
            System.out.println("dan");
            request.setAttribute("errors", errors);
            request.setAttribute("name", name);
            request.setAttribute("pass", pass);
            request.getRequestDispatcher("/views/admin/infoTranAll.jsp").include(request, response);
        } else {
            response.sendRedirect("/admin/info/transport/all");
        }

    }
}
