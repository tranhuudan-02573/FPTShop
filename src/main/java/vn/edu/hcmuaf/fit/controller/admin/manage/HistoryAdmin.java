package vn.edu.hcmuaf.fit.controller.admin.manage;

import vn.edu.hcmuaf.fit.controller.api.historyLogin.HistoryDAO;
import vn.edu.hcmuaf.fit.controller.api.historyLogin.HistoryLogin;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

import static vn.edu.hcmuaf.fit.constant.Variable.Global.JOIN_USER;

@WebServlet(urlPatterns = {"/admin/system/history/admin"})
public class HistoryAdmin extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        List<HistoryLogin> list = new HistoryDAO().list(" and users.permission = 'ADMIN'", HistoryLogin.class, null, null, null, JOIN_USER);

        request.setAttribute("list", list);

        request.getRequestDispatcher("/views/admin/history.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
<<<<<<< Updated upstream
}
=======
}
>>>>>>> Stashed changes
