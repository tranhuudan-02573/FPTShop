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

@WebFilter(urlPatterns = {"/admin/*"}, filterName = "AdminFilter")
public class AdminFilter implements Filter {
    public void init(FilterConfig config) throws ServletException {
    }

    public void destroy() {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws ServletException, IOException {
        HttpServletResponse response1 = (HttpServletResponse) response;
        User user = (User) SessionUntil.get((HttpServletRequest) request, Variable.Global.ADMIN.toString());
        if (user != null) {
            HttpServletRequest httpRequest = (HttpServletRequest) request;
            String requestUrl = httpRequest.getServletPath();

            List<Breadcrumb> bread = new ArrayList<>();
            bread.add(new Breadcrumb("Home", "/admin/home"));

            switch (requestUrl) {

                case "/admin/home":
                    request.setAttribute("breadcrumb2", bread);
                    break;

            }
            chain.doFilter(request, response);
        } else {
            response1.sendError(HttpServletResponse.SC_NOT_FOUND);
//            SessionUntil.set((HttpServletRequest) request, Variable.Global.TYPE.toString(), "error");
//            SessionUntil.set((HttpServletRequest) request, Variable.Global.MESSAGE.toString(), "Bạn không có quyền truy cập vào trang này");
//            response1.sendRedirect("/home");
        }
    }
}
