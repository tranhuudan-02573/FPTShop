package vn.edu.hcmuaf.fit.controller.admin.manage.promot;

import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.controller.admin.manage.phone.EditHandle;
import vn.edu.hcmuaf.fit.controller.api.promots.Promot;
import vn.edu.hcmuaf.fit.controller.api.promots.PromotDAO;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

@WebServlet(urlPatterns = {"/admin/manage/phone/promot"})
public class IndexHandle extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/views/admin/manage/promot/index.jsp").forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        Timestamp start = Timestamp.valueOf(request.getParameter("start_at").replaceAll("T", " ") + " :00");
        Timestamp end = Timestamp.valueOf(request.getParameter("end_at").replaceAll("T", " ") + " :00");
        Promot color = new PromotDAO().get(" and name = '" + name + "' and start_at = '" + start + "' and end_at = '" + end + "'", Promot.class, null).orElse(null);
        List<String> errors = new ArrayList<>();
        if (color != null) {

            errors.add(" khuyến mãi đã tồn tại");
            new LogDAO().saveLogInfo(request,String.format("Khuyến mãi %s đã tồn tại", color.getName()), IndexHandle.class);


        } else {

            if (start.after(end)) {
                errors.add("Ngày bắt đầu phải trước ngày kết thúc");
            } else if (end.before(start)) {
                errors.add("Ngày kết thúc phải sau ngày bắt đầu");
            } else {
                Promot color1 = new Promot();
                color1.setName(name);
                color1.setStart_at(start);
                color1.setEnd_at(end);
                new PromotDAO().insertPromot(color1);
                SessionUntil.set(request, "type", "success");
                SessionUntil.set(request, "message", "Thêm khuyến mãi thành công");
                new LogDAO().saveLogInfoAdmin(request,String.format("Khuyến mãi %s đã thêm thành công", color1.getName()), IndexHandle.class);

            }

            if (!errors.isEmpty()) {
                request.setAttribute("errors", errors);
                request.getRequestDispatcher("/views/admin/manage/promot/index.jsp").forward(request, response);
            } else {
                response.sendRedirect("/admin/manage/phone/promot");
            }


        }
    }
}
