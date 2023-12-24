package vn.edu.hcmuaf.fit.api.bills;


import com.itextpdf.kernel.pdf.PdfDocument;
import com.itextpdf.kernel.pdf.PdfReader;
import com.itextpdf.kernel.pdf.PdfWriter;
import com.itextpdf.layout.Document;

import javax.servlet.ServletException;
import javax.servlet.ServletOutputStream;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.BufferedInputStream;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.util.Optional;

@WebServlet(name = "DownloadBillServlet", value = "/download-bill")
public class DownloadAPI extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        Optional<Bill> optionalBill = BillDAO.getInstance().getBill(" and id=" + id);

        if (optionalBill.isPresent()) {
            try {
                // Set response headers for PDF download
                response.setContentType("application/pdf");
                response.setHeader("Content-Disposition", "attachment; filename=\"bill-" + id + ".pdf\"");

                // Read the entire input stream into a byte array
                byte[] dataBytes = optionalBill.get().getData().readAllBytes();

                // Create PdfDocument and Document objects
                try (ByteArrayInputStream bis = new ByteArrayInputStream(dataBytes);
                     PdfReader pdfReader = new PdfReader(bis);
                     PdfWriter pdfWriter = new PdfWriter(response.getOutputStream());
                     PdfDocument pdfDocument = new PdfDocument(pdfReader, pdfWriter);
                     Document document = new Document(pdfDocument)) {
                    // Perform operations on the Document here if needed
                }

            } catch (IOException e) {
                e.printStackTrace();
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            }
        } else {
            response.setStatus(HttpServletResponse.SC_NOT_FOUND);
        }
    }


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/all-bill");
    }
}

