package vn.edu.hcmuaf.fit.controller.web.user;

import com.fasterxml.jackson.databind.ObjectMapper;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;
import vn.edu.hcmuaf.fit.model.common.Response;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet(urlPatterns = {"/user-profile"})
public class UserController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {


        request.getRequestDispatcher("/views/web/user.jsp#panel21").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws
            ServletException, IOException {
        User u = (User) SessionUntil.get(request, Variable.Global.USER.toString());
        String name = request.getParameter("name");
        String gender = request.getParameter("gender");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        Map<String, String> map = new HashMap<>();

        List<Object> er = new ArrayList<>();


        boolean isOk = true;

        if (new UserDAO().hasEmail(email)) {
            isOk = false;
            er.add("email da ton tai");
        }
        if (new UserDAO().hasPhone(phone)) {
            isOk = false;
            er.add("phone da ton tai");
        }
        Response res = new Response();
        if (isOk) {

            u.setName(name);
            u.setGender((Integer.parseInt(gender) == 1));
            u.setEmail(email);
            u.setPhone(phone);
            u.setAddress(address);
            new UserDAO().update(u);
            if (new UserDAO().update(u)) {
                SessionUntil.set(request, "type", "success");
                SessionUntil.set(request, "message", "da cap nhat thanh cong");

                res.setType("success");
                res.setMessage("da cap nhat thanh cong");
                res.setStatus(200);
                res.setData(null);
            }
        } else {
            res.setType("error");
            res.setMessage("da cap nhat that bai");
            res.setStatus(200);
            res.setData(er);
        }

        ObjectMapper mapper = new ObjectMapper();
        String json = mapper.writeValueAsString(res);

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write(json);

    }
}
