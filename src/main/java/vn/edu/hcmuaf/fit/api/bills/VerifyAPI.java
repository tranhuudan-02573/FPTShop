package vn.edu.hcmuaf.fit.api.bills;

import com.google.gson.Gson;
import org.bouncycastle.jce.provider.BouncyCastleProvider;
import vn.edu.hcmuaf.fit.helper.pdf.PDFChecker;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.security.GeneralSecurityException;
import java.security.Security;
import java.util.List;


@WebServlet(value = "/api/verify-bill")
public class VerifyAPI extends HttpServlet {
    public static InputStream get(InputStream in) throws IOException {
        if (in.markSupported()) {
            in.reset();
        } else {
            // If mark is not supported, create a new ByteArrayInputStream
            byte[] billBytes = in.readAllBytes();
            in = new ByteArrayInputStream(billBytes);

        }
        return in;
    }


    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        if (id == null) {
            List<Bill> bills = BillDAO.getInstance().listBill("");
            boolean json = true;
            Gson gson = new Gson();
            for (Bill bill : bills) {
                if (bill.getDataSign() != null) {
                    try {

                        PDFChecker.checkDigitalSignPDF(bill.getDataSign(), "sig");
                    } catch (GeneralSecurityException e) {
                        json = false;
                    }
                }
            }

            String json1 = gson.toJson(json);
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write(json1);
        } else {
            Bill bill = BillDAO.getInstance().getBill(" and id=" + id).get();
            String json = "warning";
            Gson gson = new Gson();
            if (bill.getDataSign() != null) {
                try {
                    boolean verificationResult = PDFChecker.checkDigitalSignPDF(bill.getDataSign(), "sig");
                    json = gson.toJson(verificationResult ? "success" : "error");

                } catch (GeneralSecurityException e) {
                    json = gson.toJson("warning");
                }
            }

            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write(json);
        }
    }

    @Override
    public void init() throws ServletException {
        Security.addProvider(new BouncyCastleProvider());
        super.init();
    }
}
