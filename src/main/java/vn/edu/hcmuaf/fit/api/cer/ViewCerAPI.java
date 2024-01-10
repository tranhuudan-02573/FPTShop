package vn.edu.hcmuaf.fit.api.cer;


import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.helper.cer.Cer;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.ServletOutputStream;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@WebServlet(urlPatterns = {"/view-cer"})
public class ViewCerAPI extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String password = request.getParameter("pass-cer");
        String viewcerId = request.getParameter("viewcer-id");
        User user = (User) SessionUntil.get(request, "USER");
        Certificate certificate = CerDAO.getInstance().getCer(" and id =" + viewcerId + " and userId=" + user.getId()).get();
        Map<String, String> stringStringMap = Cer.viewCertificateDetails(certificate.getData(), password);
        List<String> errors = new ArrayList<>();
        if (stringStringMap == null) {
            SessionUntil.set(request, "stringStringMap", null);
            SessionUntil.set(request, "type", "error");
            SessionUntil.set(request, "message", "Mật khẩu không đúng");
            errors.add("Mật khẩu không đúng");
            SessionUntil.set(request, "errors7", errors);
            response.sendRedirect("/user-profile#panel25#show12");
        } else {
            SessionUntil.set(request, "stringStringMap", stringStringMap);
            response.sendRedirect("/user-profile#panel25");
        }

    }
}

