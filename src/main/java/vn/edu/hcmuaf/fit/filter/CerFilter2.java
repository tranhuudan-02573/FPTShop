package vn.edu.hcmuaf.fit.filter;

import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebFilter(urlPatterns = {"/api/verify-bill"})
public class CerFilter2 implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {

    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws ServletException, IOException {
        HttpServletResponse response1 = (HttpServletResponse) response;
        User user = (User) SessionUntil.get((HttpServletRequest) request, Variable.Global.ADMIN.toString());
        if (user == null) {
            response1.sendRedirect("/login/admin");
        } else {
            chain.doFilter(request, response);
        }
    }

    @Override
    public void destroy() {

    }
}