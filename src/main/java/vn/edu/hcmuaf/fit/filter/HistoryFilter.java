package vn.edu.hcmuaf.fit.filter;

import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.api.brands.Brand;
import vn.edu.hcmuaf.fit.api.models.Model;
import vn.edu.hcmuaf.fit.api.phones.Phone;
import vn.edu.hcmuaf.fit.api.phones.PhoneDAO;
import vn.edu.hcmuaf.fit.until.CookieUntil;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.LinkedHashSet;
import java.util.Set;

@WebFilter(urlPatterns = {"/phone-detail"})
public class HistoryFilter implements Filter {
    public void init(FilterConfig config) throws ServletException {
    }

    public void destroy() {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws ServletException, IOException {

        HttpServletRequest rq = (HttpServletRequest) request;
        HttpServletResponse rp = (HttpServletResponse) response;
        String capId = rq.getParameter("capId");
        String id = rq.getParameter("id");
        Phone phone = PhoneDAO.getInstance()
                .get(" and enable is true and (isDelete is false or isDelete is not null) and id=" + id, Phone.class, null).orElse(null);

        if (capId == null)
            rp.sendRedirect("phone-detail?id=" + phone.getId() + "&capId=" + phone.getPhoneCap2(CookieUntil.get("tinh",rq)).getCapId());
        else {
            Set<Phone> phones = (Set<Phone>) SessionUntil.get(rq, Variable.Global.HISTORY_PHONE.toString());
            Set<Brand> phoneBrand = (Set<Brand>) SessionUntil.get(rq, Variable.Global.HISTORY_BRAND.toString());
            Set<Model> phoneModel = (Set<Model>) SessionUntil.get(rq, Variable.Global.HISTORY_MODEL.toString());
            if (phones != null && phoneBrand != null) {
                phones.add(phone);
                if (phone.getModelId() != null) {
                    if (phoneModel == null)
                        phoneModel = new LinkedHashSet<>();
                    phoneModel.add(phone._model());
                    if (phoneModel.size() >= 6)
                        phoneModel.remove(phoneModel.iterator().next());
                    SessionUntil.set(rq, Variable.Global.HISTORY_MODEL.toString(), phoneModel);
                }
                phoneBrand.add(phone._brand());
                if (phones.size() >= 6) {
                    phones.remove(phones.iterator().next());
                }

                if (phoneBrand.size() >= 6) {
                    phoneBrand.remove(phoneBrand.iterator().next());
                }

                SessionUntil.set(rq, Variable.Global.HISTORY_PHONE.toString(), phones);
                SessionUntil.set(rq, Variable.Global.HISTORY_BRAND.toString(), phoneBrand);
            } else {
                phones = new LinkedHashSet<>();
                phoneBrand = new LinkedHashSet<>();

                phones.add(phone);
                phoneBrand.add(phone._brand());
                if (phone.getModelId() != null) {
                    phoneModel = new LinkedHashSet<>();
                    phoneModel.add(phone._model());
                    SessionUntil.set(rq, Variable.Global.HISTORY_MODEL.toString(), phoneModel);
                }
                SessionUntil.set(rq, Variable.Global.HISTORY_BRAND.toString(), phoneBrand);
                SessionUntil.set(rq, Variable.Global.HISTORY_PHONE.toString(), phones);
            }
            chain.doFilter(request, response);
        }
    }
}
