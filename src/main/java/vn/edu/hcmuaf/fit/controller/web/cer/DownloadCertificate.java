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

        Optional<Certificate> optionalCer = CerDAO.getInstance().getCer(" and userId=" + user.getId() + " and status = 'SELECTED'");

        if (optionalCer.isPresent()) {
            try {
                // Set response headers for PDF download
                response.setContentType("application/pkcs12");
                response.setHeader("Content-Disposition", "attachment; filename=\"cer-" + optionalCer.get().getId() + ".csr\"");

                // Read the entire input stream into a byte array
                InputStream inputStream = Cer.exportCSR(optionalCer.get().getData(), passwordCer);
                if (inputStream == null) {
                    SessionUntil.set(request, "type", "error");
                    SessionUntil.set(request, "message", "Mật khẩu không đúng!");
                    response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                    response.sendRedirect("/user-profile#panel22");
                    return;
                }
                byte[] dataBytes = inputStream.readAllBytes();

                // Send the byte array as the response output stream
                SessionUntil.set(request, "type", "success");
                SessionUntil.set(request, "message", "Download thành công!");
                response.getOutputStream().write(dataBytes);
                response.setStatus(HttpServletResponse.SC_ACCEPTED);
                response.sendRedirect("/user-profile#panel22");

            } catch (IOException e) {
                e.printStackTrace();  // Consider logging the error
                SessionUntil.set(request, "type", "error");
                SessionUntil.set(request, "message", "Something's went wrong!");
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                response.sendRedirect("/user-profile#panel22");
            }
        } else {
            SessionUntil.set(request, "type", "error");
            SessionUntil.set(request, "message", "Something's went wrong!");
            response.setStatus(HttpServletResponse.SC_NOT_FOUND);
            response.sendRedirect("/user-profile#panel22");

        }
    }
}
