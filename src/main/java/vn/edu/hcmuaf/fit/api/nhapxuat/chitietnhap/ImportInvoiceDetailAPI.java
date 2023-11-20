package vn.edu.hcmuaf.fit.api.nhapxuat.chitietnhap;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.json.JSONObject;
import vn.edu.hcmuaf.fit.until.HttpUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "ImportInvoiceDetailAPI", value = "/api/import-invoice-detail")
public class ImportInvoiceDetailAPI extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        String id = request.getParameter("id");
        ImportInvoiceDetail exportInvoiceDetail = ImportInvoiceDetailDAO.getInstance().get(" and id = " + id, ImportInvoiceDetail.class, null).get();

        JSONObject jsonObject = new JSONObject();
        jsonObject.put("item", new JSONObject(exportInvoiceDetail));
        jsonObject.put("phone", new JSONObject(exportInvoiceDetail._phone()));
        jsonObject.put("cap", new JSONObject(exportInvoiceDetail._cap()));
        response.getWriter().write(jsonObject.toString());


    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        ImportInvoiceDetail action = HttpUtil.of(request.getReader()).toModel(ImportInvoiceDetail.class);
        ImportInvoiceDetailDAO.getInstance().save(action);
        mapper.writeValue(response.getOutputStream(), action);
    }

    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");

        ImportInvoiceDetail action = HttpUtil.of(request.getReader()).toModel(ImportInvoiceDetail.class);
        ImportInvoiceDetailDAO.getInstance().update(action);
        mapper.writeValue(response.getOutputStream(), action);
    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");

        ImportInvoiceDetail action = HttpUtil.of(request.getReader()).toModel(ImportInvoiceDetail.class);
        ImportInvoiceDetailDAO.getInstance().delete(action);
        mapper.writeValue(response.getOutputStream(), action);
    }
}
