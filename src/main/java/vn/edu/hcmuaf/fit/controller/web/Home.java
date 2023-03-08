package vn.edu.hcmuaf.fit.controller.web;

import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.dao.impl.StateDAO;
import vn.edu.hcmuaf.fit.model.common.State;
import vn.edu.hcmuaf.fit.model.phone.Brand;
import vn.edu.hcmuaf.fit.model.phone.Phone;
import vn.edu.hcmuaf.fit.model.phone.Sale;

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


        List<Sale> saleList = new AbstractDAO<Sale>("sales").list(" and now() between start_at and end_at and value >40 ", Sale.class, null, null, null, null);
        List<Sale> saleListCarousel = new AbstractDAO<Sale>("sales").list(" and now() between start_at and end_at ", Sale.class, null, 6, null, null);
        List<Brand> brandList = new AbstractDAO<Brand>("brands").list("", Brand.class, null, 14, null, null);

        List<Phone> phones = new AbstractDAO<Phone>("phones").list0(" and phones.saleId is not null and phone_stateId <>" + new StateDAO().get(" and name='DA XOA'", State.class, null).get().getId(), Phone.class, null, null, Variable.Global.JOIN_PHONE, null, 5, 0);

        List<Phone> phones2 = new AbstractDAO<Phone>("phones").list0(
                " and phones.installment is true and phone_stateId <>" + new StateDAO().get(" and name='DA XOA'", State.class, null).get().getId()
                , Phone.class, null, null, Variable.Global.JOIN_PHONE, null, 5, 0);

        List<Phone> phones3 = new AbstractDAO<Phone>("phones").list0(
                "and phones.isNew is true and phone_stateId <>" + new StateDAO().get(" and name='DA XOA'", State.class, null).get().getId()
                , Phone.class, null, null, Variable.Global.JOIN_PHONE, null, 5, 0);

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

    public static void main(String[] args) {
        System.out.println(new AbstractDAO<Phone>("phones").list0(" " , Phone.class, null, null, Variable.Global.JOIN_PHONE, null, 5, 0)
);
    }

}
