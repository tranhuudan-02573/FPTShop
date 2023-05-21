package vn.edu.hcmuaf.fit.controller.admin.user;

import vn.edu.hcmuaf.fit.controller.api.transport.TransportDAO;
import vn.edu.hcmuaf.fit.controller.api.transport.TransportModel;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/admin/info/transport/all"})
public class InforTranAll extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        List<TransportModel> transport = new TransportDAO().list("", TransportModel.class, null, null, null, null);
        request.setAttribute("transport", transport);
//        UTransport transport = TranportUntil.getInfoTranport();
//        request.setAttribute("transport", transport);
        request.getRequestDispatcher("/views/admin/infoTranAll.jsp").forward(request, response);


    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
