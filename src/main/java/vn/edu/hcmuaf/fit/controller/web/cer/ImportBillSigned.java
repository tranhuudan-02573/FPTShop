package vn.edu.hcmuaf.fit.controller.web.cer;

import org.apache.pdfbox.Loader;
import org.apache.pdfbox.io.RandomAccessRead;
import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.text.PDFTextStripper;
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

@WebServlet(value = {"/import_bill_signed"})
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10,      // 10MB
        maxRequestSize = 1024 * 1024 * 50)   // 50MB
public class ImportBillSigned extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String order_id = request.getParameter("import_bill_signed_id");
        Part filePart = request.getPart("import_bill_signed_file");
        Order o = OrderDAO.getInstance().get(" and id = " + order_id, Order.class).get();
        Bill b = BillDAO.getInstance().getBill(" and id = " + o.getBillId()).get();
        PDDocument document1 = Loader.loadPDF((RandomAccessRead) b.getData());
        PDDocument document2 = Loader.loadPDF((RandomAccessRead) filePart.getInputStream());
        PDFTextStripper pdfTextStripper = new PDFTextStripper();
        String text1 = pdfTextStripper.getText(document1);
        String text = pdfTextStripper.getText(document2);
        if (!text1.equals(text)) {
            SessionUntil.set(request, "type", "error");
            SessionUntil.set(request, "message", "file không đúng");
            SessionUntil.set(request, "errors10", Arrays.asList("file không đúng"));
            response.sendRedirect("/user-profile#panel27");
        } else {
            Bill bill = new Bill();
            bill.setId(o.getBillId());
            bill.setDataSign(filePart.getInputStream());
            bill.setUpdated_at(new java.sql.Timestamp(System.currentTimeMillis()));
            BillDAO.getInstance().update(" update bills set status='đã ký' ,  data_sign = :t.dataSign, updated_at = :t.updated_at where id = :t.id", bill);
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "import thành công và đã tiến hành vận chuyển");
            response.sendRedirect("/user-profile#panel27");

        }
    }


}
