package vn.edu.hcmuaf.fit.filter;

import vn.edu.hcmuaf.fit.until.CookieUntil;

import javax.servlet.*;
import javax.servlet.annotation.*;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebFilter(urlPatterns = {"/*"})
public class LocationFilter implements Filter {
    public void init(FilterConfig config) throws ServletException {
    }

    public void destroy() {

    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws ServletException, IOException {
        CookieUntil.addIfAbsent("tinh", "260", 3, (HttpServletResponse) response, (HttpServletRequest) request);
        CookieUntil.addIfAbsent("huyen", "1663", 3, (HttpServletResponse) response, (HttpServletRequest) request);
        CookieUntil.addIfAbsent("xa", "390103", 3, (HttpServletResponse) response, (HttpServletRequest) request);
        chain.doFilter(request, response);
    }
}
