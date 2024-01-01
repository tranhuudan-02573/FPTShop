package vn.edu.hcmuaf.fit.api.bills;

import com.google.gson.Gson;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.*;
import java.security.GeneralSecurityException;
import java.util.Map;

import static vn.edu.hcmuaf.fit.helper.pdf.PDFChecker.verifyPdfSignedIntegrity;

@WebServlet(value = "/api/view-bill")
public class ViewAPI extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        InputStream billInputStream = BillDAO.getInstance().getBill(" and id=" + id).get().getDataSign();
        Map<String, String> stringStringMap = null;
        if (billInputStream != null) {
            try {
                stringStringMap = verifyPdfSignedIntegrity(billInputStream);
            } catch (GeneralSecurityException e) {
                throw new RuntimeException(e);
            }
        }
        response.setContentType("application/json");
        response.setCharacterEncoding("utf-8");
        String json = new Gson().toJson(stringStringMap);
        try (PrintWriter out = response.getWriter()) {
            out.println(json);
        }
    }


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/all-bill");
    }
}
