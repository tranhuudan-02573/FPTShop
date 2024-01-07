package vn.edu.hcmuaf.fit.controller.web.cer;

import vn.edu.hcmuaf.fit.api.bills.Bill;
import vn.edu.hcmuaf.fit.api.bills.BillDAO;
import vn.edu.hcmuaf.fit.api.cer.CerDAO;
import vn.edu.hcmuaf.fit.api.cer.Certificate;
import vn.edu.hcmuaf.fit.api.orders.Order;
import vn.edu.hcmuaf.fit.api.orders.OrderDAO;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.helper.cer.Cer;
import vn.edu.hcmuaf.fit.helper.mail.MailReceipt;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.IOException;
import java.io.InputStream;
import java.util.*;

import static vn.edu.hcmuaf.fit.helper.cer.Cer.saveCertificateToDatabase;

@WebServlet(value = {"/import-cer"})
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10,      // 10MB
        maxRequestSize = 1024 * 1024 * 50)   // 50MB
public class ImportCer extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) SessionUntil.get(request, "USER");
        String password = request.getParameter("import-pass-cer");
        Part filePart = request.getPart("file_cer");
        InputStream inputStream1 = filePart.getInputStream();
        if (!Cer.verifyKeyStorePassword(inputStream1, password)) {
            InputStream inputStream = filePart.getInputStream();
            saveCertificateToDatabase(user, inputStream);
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "import thành công");
            response.sendRedirect("/user-profile#panel25");
        } else {
            SessionUntil.set(request, "type", "error");
            SessionUntil.set(request, "message", "sai mật khẩu");
            response.sendRedirect("/user-profile#panel25");
        }

    }
}
