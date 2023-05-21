package vn.edu.hcmuaf.fit.controller.admin.manage.tranport;

import vn.edu.hcmuaf.fit.common.Transport;
import vn.edu.hcmuaf.fit.until.TranportUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/admin/manage/order/transport"})
public class IndexHandle extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        List<Transport> transportList = TranportUntil.getAllTranport();

        request.setAttribute("transports", transportList);

        System.out.println(transportList);

        request.getRequestDispatcher("/views/admin/manage/transport/index.jsp").forward(request, response);

    }


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
