package vn.edu.hcmuaf.fit.api.bills;

import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.*;
import java.util.Optional;

@WebServlet(value = "/download-bill-signed")
public class DownloadSignedAPI extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        Optional<Bill> optionalBill = BillDAO.getInstance().getBill(" and id=" + id);

        if (optionalBill.isPresent()) {
            try {
                response.setContentType("application/pdf");
                response.setHeader("Content-Disposition", "attachment; filename=bill-signed" + id + ".pdf");

                // Read the entire input stream into a byte array
                InputStream dataBytes = optionalBill.get().getDataSign();

                // Use try-with-resources for better resource management
                try (OutputStream os = response.getOutputStream(); ByteArrayInputStream bis = new ByteArrayInputStream(dataBytes.readAllBytes())) {
                    byte[] buffer = new byte[8192];
                    int bytesRead;
                    while ((bytesRead = bis.read(buffer, 0, 8192)) != -1) {
                        os.write(buffer, 0, bytesRead);
                    }
                }

                SessionUntil.set(request, "type", "success");
                SessionUntil.set(request, "message", "Download thành công!");
            } catch (IOException e) {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            }
        } else {
            response.setStatus(HttpServletResponse.SC_NOT_FOUND);
        }
    }

}

