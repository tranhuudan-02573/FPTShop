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

@WebServlet(value = {"/sign-bill"})
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10,      // 10MB
        maxRequestSize = 1024 * 1024 * 50)   // 50MB
public class SignBill extends HttpServlet {
    public static String inputStreamToBase64String(InputStream inputStream) throws IOException {
        try {
            byte[] bytes = new byte[1024];
            int bytesRead;
            StringBuilder base64StringBuilder = new StringBuilder();

            while ((bytesRead = inputStream.read(bytes)) != -1) {
                // Encode each chunk of the InputStream to Base64
                byte[] dataToEncode = Arrays.copyOf(bytes, bytesRead);
                String base64Part = Base64.getEncoder().encodeToString(dataToEncode);
                base64StringBuilder.append(base64Part);
            }

            return base64StringBuilder.toString();
        } finally {
            // Close the InputStream using try-with-resources
            if (inputStream != null) {
                inputStream.close();
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) SessionUntil.get(request, "USER");
        String order_id = request.getParameter("order_id");
        Part filePart = request.getPart("document_file");
        String password = request.getParameter("password_sign");
        List<String> errors = new ArrayList<>();
        Order o = OrderDAO.getInstance().get(" and id = " + order_id, Order.class).get();
        InputStream data = o._bill().getData();
        InputStream data2 = filePart.getInputStream();

        String base64data = inputStreamToBase64String(data);
        String base64data2 = inputStreamToBase64String(data2);
        if (base64data.equals(base64data2)) {
            Optional<Certificate> cer2 = CerDAO.getInstance().getCer(" and userId  = " + user.getId() + " and status='SELECTED'");
            if (cer2.isEmpty()) {
                SessionUntil.set(request, "type", "error");
                SessionUntil.set(request, "message", "vui lòng tạo key mới key cũ đã bị lộ ");
                response.sendRedirect("/user-profile#panel22");
            } else {
                Certificate cer = cer2.get();
                InputStream isok = Cer.signBill(data2, cer.getData(), password);
                if (isok != null) {
                    Bill bill = new Bill();
                    bill.setId(o._bill().getId());
                    bill.setUpdated_at(new java.sql.Timestamp(System.currentTimeMillis()));
                    bill.setDataSign(isok);
                    bill.setCerId(cer.getId());
                    BillDAO.getInstance().update(" update bills set status='đã ký' , cerId = :t.cerId,  data_sign = :t.dataSign, updated_at = :t.updated_at where id = :t.id", bill);
                    SessionUntil.set(request, "type", "success");
                    SessionUntil.set(request, "message", "Ký thành công và đã tiến hành vận chuyển");

                    MailReceipt.send(o.getEmail(), isok);
                    response.sendRedirect("/user-profile#panel27");
                } else {   SessionUntil.set(request, "type", "error");
                    SessionUntil.set(request, "message", "Mật khẩu không đúng");
                    errors.add("Mật khẩu không đúng");
                    SessionUntil.set(request, "error4", errors);
                    response.sendRedirect("/user-profile#panel22");
                }
            }
        } else {
            SessionUntil.set(request, "type", "error");
            SessionUntil.set(request, "message", "File không đúng với đơn hàng đang ký");
            errors.add("File không đúng với đơn hàng đang ký");
            SessionUntil.set(request, "error4", errors);
            response.sendRedirect("/user-profile#panel22");
        }


    }


}
