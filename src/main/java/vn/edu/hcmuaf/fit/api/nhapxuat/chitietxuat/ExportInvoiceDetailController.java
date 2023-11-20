package vn.edu.hcmuaf.fit.api.nhapxuat.chitietxuat;

import org.json.JSONArray;
import org.json.JSONObject;
import vn.edu.hcmuaf.fit.api.caps.Cap;
import vn.edu.hcmuaf.fit.api.caps.CapDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet(urlPatterns = {"/api/get-export-invoice-detail"})
public class ExportInvoiceDetailController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String phoneId = request.getParameter("phoneId");
        String agencyId = request.getParameter("import_invoiceId");
        List<ExportInvoiceDetail> cap =   ExportInvoiceDetailDAO.getInstance().list(" and phoneId = " + phoneId + " and export_invoiceId = " + agencyId, ExportInvoiceDetail.class, null, null, null, null);

        Map<String, List<Object>> map = new HashMap<>();
        List<Object> l = new ArrayList<>();
        String sql = "";
        if (!cap.isEmpty()) {
            for (ExportInvoiceDetail i : cap
            ) {
                l.add(i.getCapId());
            }
            map.put("cap", l);
            sql = " and id not in (<cap>)";
        }

        List<Cap> caps = new CapDAO().list(sql, Cap.class, null, null, map, null);

        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        JSONObject jsonObject = new JSONObject();
        JSONArray jsonArray = new JSONArray();

        for (Cap c : caps) {
            JSONObject json = new JSONObject(c);
            jsonArray.put(json);
        }

        jsonObject.put("caps", jsonArray);
        response.getWriter().write(jsonObject.toString());

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
