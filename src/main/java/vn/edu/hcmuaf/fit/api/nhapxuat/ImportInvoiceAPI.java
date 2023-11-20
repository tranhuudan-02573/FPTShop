package vn.edu.hcmuaf.fit.api.nhapxuat;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.json.JSONObject;
import vn.edu.hcmuaf.fit.until.HttpUtil;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;

@WebServlet(name = "ImportInvoiceAPI", value = "/api/import-invoice")
public class ImportInvoiceAPI extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        String id = request.getParameter("id");
        ImportInvoice importInvoice = ImportInvoiceDAO.getInstance().get(" and id = " + id, ImportInvoice.class, null).get();
        JSONObject jsonObject = new JSONObject();
        jsonObject.put("importInvoice", new JSONObject(importInvoice));
        jsonObject.put("vendor", new JSONObject(importInvoice._vendor()));
        jsonObject.put("agency", new JSONObject(importInvoice._agency()));
        jsonObject.put("user", new JSONObject(importInvoice._user()));
        response.getWriter().write(jsonObject.toString());
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        ImportInvoice action = HttpUtil.of(request.getReader()).toModel(ImportInvoice.class);
        ImportInvoiceDAO.getInstance().save(action);
        mapper.writeValue(response.getOutputStream(), action);
    }

    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");

        ImportInvoice action = HttpUtil.of(request.getReader()).toModel(ImportInvoice.class);
        ImportInvoiceDAO.getInstance().update(action);
        mapper.writeValue(response.getOutputStream(), action);
    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");

        ImportInvoice action = HttpUtil.of(request.getReader()).toModel(ImportInvoice.class);
        ImportInvoiceDAO.getInstance().delete(action);
        mapper.writeValue(response.getOutputStream(), action);
    }
}
