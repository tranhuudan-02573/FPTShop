package vn.edu.hcmuaf.fit.controller.user;

import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.dao.impl.UserDAO;
import vn.edu.hcmuaf.fit.model.user.User;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(urlPatterns = {"/signup-google"})
public class SignUp extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = (String) request.getAttribute("email");
        User user = new UserDAO().get(" and email ='" + email + "'", User.class, null).orElse(null);
        if (user == null) {
            request.setAttribute("type", "error");
            request.setAttribute("message", "mail nay ko ton tai");
            request.getRequestDispatcher("/home?page=1&different=moi").include(request, response);
        } else {
            if (!user.getMethod().equals(Variable.Global.PASS.toString()) && !user.isActive()) {
                request.setAttribute("user", user);
                request.getRequestDispatcher("/views/web/signin.jsp").forward(request, response);
            }

        }

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String numberPhone = request.getParameter("phone");
        String address = request.getParameter("address");
        String email = request.getParameter("email");
        User user = new UserDAO().get(" and email='" + email + "'", User.class, null).orElse(null);
        System.out.println(user);
        if (user != null && !(new UserDAO().hasPhone(numberPhone))) {
            user.setPhone(numberPhone);
            user.setAddress(address);
            user.setActive(true);
            user.setEnable(true);
            user.setUserState("DANG HOAT DONG");
            new UserDAO().update(user);
            SessionUntil.set(request, Variable.Global.USER.toString(), user);
            request.setAttribute("type", "success");
            request.setAttribute("message", "dang nhap thanh cong");
            request.getRequestDispatcher("/home?page=1&different=moi").forward(request, response);
        } else {
            request.setAttribute("type", "error");
            request.setAttribute("message", "sdt đã tồn tại vui lòng nhập sdt khác");
            request.getRequestDispatcher("/views/web/signup.jsp").include(request, response);
        }


    }
}
