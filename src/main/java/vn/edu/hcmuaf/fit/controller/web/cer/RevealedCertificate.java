package vn.edu.hcmuaf.fit.controller.web.cer;

import com.google.gson.Gson;
import org.apache.http.impl.conn.SystemDefaultRoutePlanner;
import vn.edu.hcmuaf.fit.api.bills.BillDAO;
import vn.edu.hcmuaf.fit.api.cer.CerDAO;
import vn.edu.hcmuaf.fit.api.cer.Certificate;
import vn.edu.hcmuaf.fit.api.orders.OrderDAO;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.helper.cer.Cer;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.util.List;
import java.util.Optional;

@WebServlet(value = {"/revealed-cer"})
public class RevealedCertificate extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        User acc = (User) SessionUntil.get(request, "USER");
        Certificate cer = CerDAO.getInstance().getCer(" and userId  = " + acc.getId() + " and status='SELECTED'").get();
        if (cer == null) return;
        java.sql.Timestamp timestamp = new java.sql.Timestamp(System.currentTimeMillis());


        CerDAO.getInstance().update(" UPDATE orders" +
                " JOIN bills ON orders.billId = bills.id AND bills.cerId = " + cer.getId() + "" +
                " SET orders.status = 'Đã hủy'" +
                " WHERE orders.status IN ('Chờ xác nhận', 'đã xác nhận') ", null);

//        Change status certificate
        CerDAO.getInstance().update(" update certificates set status = 'EXPIRED' where userId = " + acc.getId(), null);
        Gson gson = new Gson();
        response.getWriter().write(gson.toJson("success"));
    }
}
