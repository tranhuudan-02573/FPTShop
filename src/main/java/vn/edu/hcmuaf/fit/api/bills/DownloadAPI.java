package vn.edu.hcmuaf.fit.api.bills;


import javax.servlet.ServletException;
import javax.servlet.ServletOutputStream;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.BufferedInputStream;
import java.io.IOException;
import java.util.Optional;

@WebServlet(name = "DownloadBillServlet", value = "/download-bill")
public class DownloadAPI extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        String fileName = "bill-" + id + ".pdf";
        Optional<Bill> optionalBill = BillDAO.getInstance().get(" and id=" + id, Bill.class);

        if (optionalBill.isPresent()) {
            try (BufferedInputStream bis = new BufferedInputStream(optionalBill.get().getData())) {
                response.setContentType("application/octet-stream");
                response.setContentLength(bis.available());
                response.setHeader("Content-Disposition", "attachment; filename=\"" + fileName + "\"");

                try (ServletOutputStream sos = response.getOutputStream()) {
                    byte[] bufferData = new byte[1024];
                    int read;
                    while ((read = bis.read(bufferData)) != -1) {
                        sos.write(bufferData, 0, read);
                    }
                    sos.flush();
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

