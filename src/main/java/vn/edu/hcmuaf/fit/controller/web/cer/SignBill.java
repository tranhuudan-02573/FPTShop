package vn.edu.hcmuaf.fit.controller.web.cer;

import vn.edu.hcmuaf.fit.api.bills.Bill;
import vn.edu.hcmuaf.fit.api.bills.BillDAO;
import vn.edu.hcmuaf.fit.api.cer.CerDAO;
import vn.edu.hcmuaf.fit.api.cer.Certificate;
import vn.edu.hcmuaf.fit.api.orders.Order;
import vn.edu.hcmuaf.fit.api.orders.OrderDAO;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.helper.cer.Cer;
import vn.edu.hcmuaf.fit.helper.cer.MyPairKey;
import vn.edu.hcmuaf.fit.helper.cer.PDFDigitalSigning;
import vn.edu.hcmuaf.fit.helper.convert.ConvertToBytes;
import vn.edu.hcmuaf.fit.helper.mail.MailReceipt;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import javax.swing.*;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.security.KeyStore;
import java.security.PrivateKey;
import java.util.ArrayList;
import java.util.Base64;
import java.util.List;

@WebServlet(value = {"/sign-bill"})
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10,      // 10MB
        maxRequestSize = 1024 * 1024 * 50)   // 50MB
public class SignBill extends HttpServlet {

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

        String base64data = ConvertToBytes.inputStreamToBase64String(data);
        String base64data2 = ConvertToBytes.inputStreamToBase64String(data2);
        if (base64data.equals(base64data2)) {
            Certificate cer = CerDAO.getInstance().getCer(" and userId  = " + user.getId() + " and status='SELECTED'").get();

            InputStream isok = Cer.signBill(data2, cer.getData(), password);
            System.out.println(isok);
            if (isok != null) {
                Bill bill = new Bill();
                bill.setId(o._bill().getId());
                bill.setUpdated_at(new java.sql.Timestamp(System.currentTimeMillis()));
                bill.setDataSign(isok);
                bill.setCerId(cer.getId());

                BillDAO.getInstance().update(" update bills set status='đã ký' ,cerId = :t.cerId,  data_sign = :t.dataSign, updated_at = :t.updated_at where id = :t.id", bill);
                SessionUntil.set(request, "type", "success");
                SessionUntil.set(request, "message", "Ký thành công và đã tiến hành vận chuyển");

                MailReceipt.send(o.getEmail(), isok);
                response.sendRedirect("/user-profile#panel27");
            } else {
                errors.add("Mật khẩu không đúng");
                SessionUntil.set(request, "error4", errors);
                response.sendRedirect("/user-profile#panel22");
            }
        } else {
            errors.add("File không đúng với đơn hàng đang ký");
            SessionUntil.set(request, "error4", errors);
            response.sendRedirect("/user-profile#panel22");
        }


    }

    public static void main(String[] args) {
        InputStream data2 = BillDAO.getInstance().getBill(" and id= 10").get().getData();
        InputStream data = CerDAO.getInstance().getCer(" and id = 17").get().getData();

        InputStream isok = Cer.signBill(data2, data, "123123");
        System.out.println(isok);
        Bill bill = new Bill();
        bill.setId(10);
        bill.setUpdated_at(new java.sql.Timestamp(System.currentTimeMillis()));
        bill.setDataSign(isok);

        BillDAO.getInstance().update(" update bills set status='đã ký' ,  data_sign = :t.dataSign, updated_at = :t.updated_at where id = :t.id", bill);


    }
}
