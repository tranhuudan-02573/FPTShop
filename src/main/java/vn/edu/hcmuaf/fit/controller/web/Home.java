package vn.edu.hcmuaf.fit.controller.web;

import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.controller.api.brands.Brand;
import vn.edu.hcmuaf.fit.controller.api.phones.Phone;
import vn.edu.hcmuaf.fit.controller.api.sales.Sale;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/home"})
public class Home extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        new LogDAO().saveLogInfo(request, "Vào trang Home", Home.class);
        List<Sale> saleList = new AbstractDAO<Sale>("sales").list(" and ( NOW() BETWEEN start_at AND end_at   OR NOW() > DATE_SUB(start_at, INTERVAL 5 HOUR) OR NOW() < DATE_ADD(end_at, INTERVAL 5 HOUR) )", Sale.class, null, null, null, null);
        List<Sale> saleListCarousel = new AbstractDAO<Sale>("sales").list(" and now() between start_at and end_at ", Sale.class, null, 6, null, null);
        List<Brand> brandList = new AbstractDAO<Brand>("brands").list("", Brand.class, null, 14, null, null);

        List<Phone> phones = new AbstractDAO<Phone>("phones").list0(" and isNew is true ", Phone.class, null, null, null, null, 5, 0);

        List<Phone> phones2 = new AbstractDAO<Phone>("phones").list0(
                " and installment is true "
                , Phone.class, null, null, null, null, 5, 0);

        List<Phone> phones3 = new AbstractDAO<Phone>("phones").list0(
                " and saleId is not null"
                , Phone.class, null, null, null, null, 5, 0);

        request.setAttribute("phones", phones);
        request.setAttribute("phones2", phones2);
        request.setAttribute("phones3", phones3);
        request.setAttribute("brandList", brandList);
        request.setAttribute("saleList", saleList);
        request.setAttribute("saleListCarousel", saleListCarousel);
        request.getRequestDispatcher("/views/web/index.jsp").forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }


}