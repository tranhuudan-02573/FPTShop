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

@WebFilter(urlPatterns = {"/admin/info/*"})
public class AdminInfo implements Filter {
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
            if (user.get("INFO") != null && user.get("INFO").isLicensed()) {

                HttpServletRequest httpRequest = (HttpServletRequest) request;
                String requestUrl = httpRequest.getServletPath();

                List<Breadcrumb> bread = new ArrayList<>();
                bread.add(new Breadcrumb("Home", "/admin/home"));

                switch (requestUrl) {
                    case "/admin/info":
                        bread.add(new Breadcrumb("thông tin", null));
                        request.setAttribute("breadcrumb2", bread);
                        break;
                    case "/admin/info/change-pass":
                        bread.add(new Breadcrumb("thông tin", "/admin/info"));
                        bread.add(new Breadcrumb("đổi mật khẩu", null));
                        request.setAttribute("breadcrumb2", bread);
                        break;
                    case "/admin/info/transport/all":
                        bread.add(new Breadcrumb("danh sách tài khoản vận chuyển", null));
                        request.setAttribute("breadcrumb2", bread);
                        break;
                    case "/admin/info/transport":
                        bread.add(new Breadcrumb("danh sách tài khoản vận chuyển", "/admin/info/transport/all"));
                        bread.add(new Breadcrumb("thông tin tài khoản vận chuyển", null));
                        request.setAttribute("breadcrumb2", bread);
                        break;
                    case "/admin/info/transport/change-pass":
                        bread.add(new Breadcrumb("thông tin tài khoản vận chuyển", "/admin/info/transport"));
                        bread.add(new Breadcrumb("đổi mật khẩu tài khoản vận chuyển", null));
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
