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

@WebFilter(urlPatterns = {"/admin/system/*"})
public class SystemFilter implements Filter {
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
            if (user.get("PEOPLE") != null && user.get("PEOPLE").isLicensed()) {
                HttpServletRequest httpRequest = (HttpServletRequest) request;
                String requestUrl = httpRequest.getServletPath();

                List<Breadcrumb> bread = new ArrayList<>();
                bread.add(new Breadcrumb("Home", "/admin/home"));

                switch (requestUrl) {

                    case "/admin/system/log":
                        bread.add(new Breadcrumb("Quản lý log", null));
                        request.setAttribute("breadcrumb2", bread);
                        break;
                    case "/admin/system/token":
                        bread.add(new Breadcrumb("Quản lý token", null));
                        request.setAttribute("breadcrumb2", bread);
                        break;
                    case "/admin/system/history/user":
                        bread.add(new Breadcrumb("Quản lý lịch sử đăng nhập người dùng", null));
                        request.setAttribute("breadcrumb2", bread);
                        break;
                    case "/admin/system/store/phone-store":
                        bread.add(new Breadcrumb("khôi phục điện thoại đã xóa", null));
                        request.setAttribute("breadcrumb2", bread);
                        break;
                    case "/admin/system/store/user-store":
                        bread.add(new Breadcrumb("Khôi phục user đã xóa", null));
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
