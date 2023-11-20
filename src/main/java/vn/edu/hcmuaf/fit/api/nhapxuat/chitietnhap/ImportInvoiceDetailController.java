package vn.edu.hcmuaf.fit.api.nhapxuat.chitietnhap;

import org.json.JSONArray;
import org.json.JSONObject;
import vn.edu.hcmuaf.fit.api.caps.Cap;
import vn.edu.hcmuaf.fit.api.caps.CapDAO;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet(urlPatterns = {"/api/get-import-invoice-detail"})
public class ImportInvoiceDetailController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String phoneId = request.getParameter("phoneId");
        String agencyId = request.getParameter("import_invoiceId");
        List<ImportInvoiceDetail> cap = ImportInvoiceDetailDAO.getInstance().list(" and phoneId = " + phoneId + " and import_invoiceId = " + agencyId, ImportInvoiceDetail.class, null, null, null, null);

        Map<String, List<Object>> map = new HashMap<>();
        List<Object> l = new ArrayList<>();
        String sql = "";
        if (!cap.isEmpty()) {
            for (ImportInvoiceDetail i : cap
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
