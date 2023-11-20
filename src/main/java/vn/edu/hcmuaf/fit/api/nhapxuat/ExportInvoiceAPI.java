package vn.edu.hcmuaf.fit.api.nhapxuat;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.json.JSONObject;
import vn.edu.hcmuaf.fit.until.HttpUtil;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;

@WebServlet(name = "ExportInvoiceAPI", value = "/api/export-invoice")
public class ExportInvoiceAPI extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        String id = request.getParameter("id");
        ExportInvoice exportInvoice = ExportInvoiceDAO.getInstance().get(" and id = " + id, ExportInvoice.class, null).get();
        JSONObject jsonObject = new JSONObject();
        jsonObject.put("exportInvoice", new JSONObject(exportInvoice));
        jsonObject.put("agency", new JSONObject(exportInvoice._agency()));
        jsonObject.put("user", new JSONObject(exportInvoice._user()));
        response.getWriter().write(jsonObject.toString());
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        ExportInvoice action = HttpUtil.of(request.getReader()).toModel(ExportInvoice.class);
        ExportInvoiceDAO.getInstance().save(action);
        mapper.writeValue(response.getOutputStream(), action);
    }

    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");

        ExportInvoice action = HttpUtil.of(request.getReader()).toModel(ExportInvoice.class);
        ExportInvoiceDAO.getInstance().update(action);
        mapper.writeValue(response.getOutputStream(), action);

    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");

        ExportInvoice action = HttpUtil.of(request.getReader()).toModel(ExportInvoice.class);
        ExportInvoiceDAO.getInstance().delete(action);
        mapper.writeValue(response.getOutputStream(), action);
    }
}
