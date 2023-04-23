package vn.edu.hcmuaf.fit.filter;

import vn.edu.hcmuaf.fit.dao.impl.BrandDAO;
import vn.edu.hcmuaf.fit.dao.impl.ModelDAO;
import vn.edu.hcmuaf.fit.dao.impl.PhoneCapDAO;
import vn.edu.hcmuaf.fit.dao.impl.PhoneDAO;
import vn.edu.hcmuaf.fit.model.common.Breadcrumb;
import vn.edu.hcmuaf.fit.model.phone.Brand;
import vn.edu.hcmuaf.fit.model.phone.Model;
import vn.edu.hcmuaf.fit.model.phone.Phone;
import vn.edu.hcmuaf.fit.model.phone.PhoneCap;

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
                PhoneCap pp = new PhoneCapDAO().list("and phoneId = " + id, PhoneCap.class, null, null, null, null).get(0);
                Phone p = new PhoneDAO().get("and id = " + id, Phone.class, null).orElse(null);
                bread.add(new Breadcrumb("Điên thoại", "/phone-filter"));
                bread.add(new Breadcrumb(p._brand().getName(), "/phone-filter?brandCheck=" + p.getBrandId()));
                if (p.getModelId() != null)
                    bread.add(new Breadcrumb(p._model().getName(), "/phone-filter?modelCheck=" + p.getModelId()));
                if (capId != null) {
                    pp = new PhoneCapDAO().get("and capId = " + capId + " and phoneId = " + id, PhoneCap.class, null).orElse(null);
                }
                bread.add(new Breadcrumb(pp.buildName(), null));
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
