package vn.edu.hcmuaf.fit.api.cer;


import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.ServletOutputStream;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;

@WebServlet(name = "DownloadJKSFileAPI", urlPatterns = {"/download-JKSFile"})
public class DownloadJKSFileAPI extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String fileName = request.getParameter("fileName"); //"keystore.jks";
        if (fileName == null || fileName.isEmpty()) {
            throw new ServletException("File name can't be null or empty");
        }

        ServletContext context = request.getServletContext();
        String fullPath = context.getRealPath("/template/keystore.jks");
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
            e.printStackTrace(); // Log or handle the exception appropriately
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Internal Server Error");
        }
    }
}

