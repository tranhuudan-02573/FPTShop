package vn.edu.hcmuaf.fit.filter;

import vn.edu.hcmuaf.fit.controller.api.brands.BrandDAO;
import vn.edu.hcmuaf.fit.controller.api.models.ModelDAO;
import vn.edu.hcmuaf.fit.controller.api.phoneCap.PhoneCapDAO;
import vn.edu.hcmuaf.fit.controller.api.phones.PhoneDAO;
import vn.edu.hcmuaf.fit.model.common.Breadcrumb;
import vn.edu.hcmuaf.fit.controller.api.brands.Brand;
import vn.edu.hcmuaf.fit.controller.api.models.Model;
import vn.edu.hcmuaf.fit.controller.api.phones.Phone;
import vn.edu.hcmuaf.fit.controller.api.phoneCap.PhoneCap;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebFilter(urlPatterns = {"/*"})
public class BreadcrumbFilter implements Filter {

    public void init(FilterConfig config) throws ServletException {

    }

    public void destroy() {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws ServletException, IOException {

        HttpServletRequest httpRequest = (HttpServletRequest) request;
        String requestUrl = httpRequest.getServletPath();

        List<Breadcrumb> bread = new ArrayList<>();
        bread.add(new Breadcrumb("Trang chủ", "/"));

        switch (requestUrl) {
            case "/phone-filter":
                String[] brand = request.getParameterValues("brandCheck");
                String[] model = request.getParameterValues("modelCheck");
                bread.add(new Breadcrumb("Điên thoại", "/phone-filter"));
                if (brand != null && model == null) {

                    bread.add(new Breadcrumb(process(brand, null), null));
                }
                if (model != null && brand == null) {
                    bread.add(new Breadcrumb(process(null, model), null));
                }
                if (model != null && brand != null) {
                    bread.add(new Breadcrumb(process(brand, model), null));

                }
                if (model == null && brand == null) {
                    bread.add(new Breadcrumb("All", null));
                }

                request.setAttribute("breadcrumb", bread);
                break;
            case "/phone-detail":
                String id = request.getParameter("id");
                String capId = request.getParameter("capId");
                Phone p = new PhoneDAO().get("and id = " + id, Phone.class, null).orElse(null);
                bread.add(new Breadcrumb("Điên thoại", "/phone-filter"));
                assert p != null;
                bread.add(new Breadcrumb(p._brand().getName(), "/phone-filter?brandCheck=" + p.getBrandId()));
                if (p.getModelId() != null)
                    bread.add(new Breadcrumb(p._model().getName(), "/phone-filter?modelCheck=" + p.getModelId()));
                if (capId != null) {
                    p.setPhoneCap(new PhoneCapDAO().get("and capId = " + capId + " and phoneId = " + id, PhoneCap.class, null).get());
                }
                bread.add(new Breadcrumb(p.getPhoneCap().buildName(), null));
                request.setAttribute("breadcrumb", bread);
                break;
            case "/user-profile":
                bread.add(new Breadcrumb("thông tin", null));
                request.setAttribute("breadcrumb", bread);
                break;
            case "/carts":
                bread.add(new Breadcrumb("giỏ hàng", null));
                request.setAttribute("breadcrumb", bread);
                break;
            case "/checkout":
                bread.add(new Breadcrumb("giỏ hàng", "/carts"));
                bread.add(new Breadcrumb("thanh toán", null));
                request.setAttribute("breadcrumb", bread);
                break;

        }


        chain.doFilter(request, response);
    }


    public String process(String[] ss, String[] ss2) {
        StringBuilder sb = new StringBuilder();
        if (ss != null) {


            int[] ids = new int[ss.length];

            for (int i = 0; i < ss.length; i++) {
                ids[i] = Integer.parseInt(ss[i]);
            }
            List<Brand> b = new BrandDAO().list(ids);
            int[] count = {0};
            b.forEach(s -> {
                sb.append(s.getName());
                count[0]++;
                if (count[0] != b.size()) {
                    sb.append(", ");
                }
            });


        }

        if (ss != null && ss2 != null)
            sb.append(" - ");

        if (ss2 != null) {
            int[] ids2 = new int[ss2.length];

            for (int i = 0; i < ss2.length; i++) {
                ids2[i] = Integer.parseInt(ss2[i]);
            }
            int[] count = {0};
            List<Model> m = new ModelDAO().list(ids2);
            m.forEach(s -> {
                sb.append(s.getName());
                count[0]++;
                if (count[0] != m.size()) {
                    sb.append(", ");
                }
            });
        }
        return sb.toString();
    }


}
