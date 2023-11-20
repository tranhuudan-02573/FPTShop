package vn.edu.hcmuaf.fit.controller.web.invoice;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.ServletOutputStream;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.*;

@WebServlet(name = "DownloadInvoice_Servlet", value = "/download-invoice")
public class DownloadInvoice extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String fileName = request.getParameter("fileName");
        if (fileName == null || fileName.isEmpty()) {
            throw new ServletException("File name can't be null or empty");
        }

        ServletContext context = request.getServletContext();
        String fullPath = context.getRealPath("/template/invoice.pdf");
        File file = new File(fullPath);

        if (!file.exists()) {
            throw new ServletException("File doesn't exist on the server");
        }

        try (BufferedInputStream bis = new BufferedInputStream(new FileInputStream(file));
             ServletOutputStream sos = response.getOutputStream()) {

            String mimeType = context.getMimeType(file.getAbsolutePath());
            response.setContentType(mimeType != null ? mimeType : "application/octet-stream");
            response.setContentLength((int) file.length());
            response.setHeader("Content-Disposition", "attachment; filename=\"" + fileName + "\"");

            byte[] bufferData = new byte[1024];
            int read;
            while ((read = bis.read(bufferData)) != -1) {
                sos.write(bufferData, 0, read);
            }

            System.out.println("File downloaded at the client successfully");
        } catch (IOException e) {
            throw new ServletException("Error while processing the file download", e);
        }
    }
}
