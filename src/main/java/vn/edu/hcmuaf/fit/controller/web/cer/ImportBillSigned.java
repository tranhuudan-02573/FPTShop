package vn.edu.hcmuaf.fit.controller.web.cer;

import com.itextpdf.kernel.pdf.PdfDocument;
import com.itextpdf.kernel.pdf.PdfReader;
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

@WebServlet(value = {"/import-bill-signed"})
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
        String hash = b.getHash();
        PdfReader reader = new PdfReader(filePart.getInputStream());
        PdfDocument pdfDoc = new PdfDocument(reader);
        String hash1 = pdfDoc.getDocumentInfo().getMoreInfo("hash");
        System.out.println(hash1);
        System.out.println(hash);
        System.out.println(hash1.equals(hash));
        if (hash1.equals(hash)) {
            Bill bill = new Bill();
            bill.setId(o.getBillId());
            bill.setDataSign(filePart.getInputStream());
            bill.setUpdated_at(new java.sql.Timestamp(System.currentTimeMillis()));
            BillDAO.getInstance().update(" update bills set status='đã ký' ,  data_sign = :t.dataSign, updated_at = :t.updated_at where id = :t.id", bill);
            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "import thành công và đã tiến hành vận chuyển");
            response.sendRedirect("/user-profile#panel27");
        } else {
            SessionUntil.set(request, "type", "error");
            SessionUntil.set(request, "message", "file không đúng");
            SessionUntil.set(request, "errors10", Arrays.asList("file không đúng"));
            response.sendRedirect("/user-profile#panel22");
        }
    }

    public static void main(String[] args) {
        System.out.println("2938a7d5dc2712e700044aac6d1606a4ea64baed1f0bc31b97e1acf5edfb60c2".equals("2938a7d5dc2712e700044aac6d1606a4ea64baed1f0bc31b97e1acf5edfb60c2"));
    }


}
