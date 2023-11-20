package vn.edu.hcmuaf.fit.filter;

import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.commnon.Breadcrumb;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebFilter(urlPatterns = {"/admin/manage/phone/*", "/admin/manage/phonecolor/*", "/admin/manage/phonecap/*", "/admin/manage/phonespec/*", "/admin/manage/phonepromot/*", "/admin/manage/phoneendow/*"})
public class PhoneAdminFilter implements Filter {
    public void init(FilterConfig config) throws ServletException {
    }

    public void destroy() {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws ServletException, IOException {
        HttpServletRequest request1 = (HttpServletRequest) request;
        HttpServletResponse response1 = (HttpServletResponse) response;
        User user = (User) SessionUntil.get(request1, Variable.Global.ADMIN.toString());
        if (user != null) {
            if (user.get("PHONE") != null && user.get("PHONE").isLicensed()) {


                HttpServletRequest httpRequest = (HttpServletRequest) request;
                String requestUrl = httpRequest.getServletPath();

                List<Breadcrumb> bread = new ArrayList<>();
                bread.add(new Breadcrumb("Home", "/admin/home"));

                switch (requestUrl) {

                    case "/admin/manage/phone":
                        bread.add(new Breadcrumb("Quản lý sản phẩm", null));
                        request.setAttribute("breadcrumb2", bread);
                        break;
                    case "/admin/manage/phone/color":
                        bread.add(new Breadcrumb("Quản lý màu sắc", null));
                        request.setAttribute("breadcrumb2", bread);
                        break;
                    case "/admin/manage/phone/cap":
                        bread.add(new Breadcrumb("Quản lý bộ nhớ", null));
                        request.setAttribute("breadcrumb2", bread);
                        break;
                    case "/admin/manage/phone/spec":
                        bread.add(new Breadcrumb("Quản lý thông số", null));
                        request.setAttribute("breadcrumb2", bread);
                        break;
                    case "/admin/manage/phone/spectype":
                        bread.add(new Breadcrumb("Quản lý loại thông số", null));
                        request.setAttribute("breadcrumb2", bread);
                        break;
                    case "/admin/manage/phone/sale":
                        bread.add(new Breadcrumb("Quản lý khuyến mãi", null));
                        request.setAttribute("breadcrumb2", bread);
                        break;
                    case "/admin/manage/phone/model":
                        bread.add(new Breadcrumb("Quản lý dòng", null));
                        request.setAttribute("breadcrumb2", bread);
                        break;
                    case "/admin/manage/phone/brand":
                        bread.add(new Breadcrumb("Quản lý hãng", null));
                        request.setAttribute("breadcrumb2", bread);
                        break;
                    case "/admin/manage/phone/endow":
                        bread.add(new Breadcrumb("Quản lý ưu đãi", null));
                        request.setAttribute("breadcrumb2", bread);
                        break;

                }

                chain.doFilter(request, response);
            } else {
                SessionUntil.set(request1, Variable.Global.TYPE.toString(), "error");
                SessionUntil.set(request1, Variable.Global.MESSAGE.toString(), "bạn không có quyền");
                response1.sendRedirect("/admin/home");
            }

        } else {
            SessionUntil.set(request1, Variable.Global.TYPE.toString(), "error");
            SessionUntil.set(request1, Variable.Global.MESSAGE.toString(), "bạn không có quyền");
            response1.sendRedirect("/home");
        }


    }
}
