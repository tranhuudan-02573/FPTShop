package vn.edu.hcmuaf.fit.controller.web.cer;

import vn.edu.hcmuaf.fit.api.cer.CerDAO;
import vn.edu.hcmuaf.fit.api.cer.Certificate;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.helper.cer.Cer;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

@WebServlet(urlPatterns = {"/download-csr"})
public class DownloadCertificate extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) SessionUntil.get(request, "USER");
        String passwordCer = request.getParameter("password-cer-download");
        String idCer = (request.getParameter("download-cer-id"));
        System.out.println("CER ID: " + idCer);
        System.out.println("USER ID: " + user.getId());
        Optional<Certificate> optionalCer = CerDAO.getInstance().getCer(" and id= " + (idCer) + " and userId=" + user.getId());
        List<String> error = new ArrayList<>();
        try {
            InputStream inputStream = Cer.exportCSR(optionalCer.get().getData(), passwordCer);
            if (inputStream == null) {
                SessionUntil.set(request, "type", "error");
                SessionUntil.set(request, "message", "Mật khẩu không đúng!");
                error.add("Mật khẩu không đúng!");
                SessionUntil.set(request, "errors9", error);
                response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                response.sendRedirect("/user-profile#panel25");
            } else {
                byte[] dataBytes = inputStream.readAllBytes();
                SessionUntil.set(request, "type", "success");
                SessionUntil.set(request, "message", "Download thành công!");
                response.getOutputStream().write(dataBytes);
                response.setStatus(HttpServletResponse.SC_ACCEPTED);
                response.setContentType("application/pkcs12");
                response.setHeader("Content-Disposition", "attachment; filename=\"cer-" + optionalCer.get().getId() + ".csr\"");
                response.sendRedirect("/user-profile#panel25");
            }
        } catch (IOException e) {
            error.add("Something's went wrong!");
            SessionUntil.set(request, "errors9", error);
            SessionUntil.set(request, "type", "error");
            SessionUntil.set(request, "message", "Something's went wrong!");
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.sendRedirect("/user-profile#panel25");
        }
    }
}
