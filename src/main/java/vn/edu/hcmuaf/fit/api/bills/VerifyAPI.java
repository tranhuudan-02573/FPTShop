package vn.edu.hcmuaf.fit.api.bills;

import com.google.gson.Gson;
import vn.edu.hcmuaf.fit.helper.pdf.PDFChecker;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;


@WebServlet(name = "ViewBillServlet", value = "/api/verify-bill")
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
        Bill bill = BillDAO.getInstance().getBill(" and id=" + id).get();
        boolean verificationResult = PDFChecker.checkDigitalSignPDF(bill.getDataSign(), "sig");
        Gson gson = new Gson();
        String json = gson.toJson(verificationResult);
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write(json);
    }
}
