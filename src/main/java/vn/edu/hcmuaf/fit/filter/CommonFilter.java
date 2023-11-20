package vn.edu.hcmuaf.fit.filter;

import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.api.cartItems.Carts;
import vn.edu.hcmuaf.fit.until.CookieUntil;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebFilter(urlPatterns = {"/*"}, filterName = "CartFilter")
public class CommonFilter implements Filter {
    public void init(FilterConfig config) throws ServletException {
    }

    public void destroy() {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws ServletException, IOException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;

        String requestURI = httpRequest.getRequestURI();

        if (!requestURI.startsWith("/admin/")) {
            Carts carts = (Carts) SessionUntil.get(httpRequest, Variable.Global.CART.toString());
            if (carts == null) SessionUntil.set(httpRequest, Variable.Global.CART.toString(), new Carts());
        }
        CookieUntil.addIfAbsent("tinh", "260", 3, (HttpServletResponse) response, (HttpServletRequest) request);
        CookieUntil.addIfAbsent("huyen", "1663", 3, (HttpServletResponse) response, (HttpServletRequest) request);
        CookieUntil.addIfAbsent("xa", "390103", 3, (HttpServletResponse) response, (HttpServletRequest) request);
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        chain.doFilter(request, response);
    }
}
