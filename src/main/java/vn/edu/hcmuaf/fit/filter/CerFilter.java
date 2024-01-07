<<<<<<< Updated upstream
package vn.edu.hcmuaf.fit.filter;

import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.commnon.Breadcrumb;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebFilter(urlPatterns = {"/download-bill", "/view-cer", "/download-bill-signed", "/api/verify-bill", "/api/view-bill", "/download-cer", "/change-pass-cer", "/create-cer", "/download-csr", "/extend-cer", "/import_bill_signed", "/import-cer", "/revealed-cer", "/sign-bill"})
public class CerFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {

    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws ServletException, IOException {
        HttpServletResponse response1 = (HttpServletResponse) response;
        User user = (User) SessionUntil.get((HttpServletRequest) request, Variable.Global.USER.toString());
        if (user == null) {
            response1.sendRedirect("/home#show");
        } else {
            chain.doFilter(request, response);
        }
    }

    @Override
    public void destroy() {

    }
}
=======
package vn.edu.hcmuaf.fit.filter;

import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.commnon.Breadcrumb;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebFilter(urlPatterns = {"/download-bill", "/view-cer", "/download-bill-signed", "/api/verify-bill", "/api/view-bill", "/download-cer", "/change-pass-cer", "/create-cer", "/download-csr", "/extend-cer", "/import_bill_signed", "/import-cer", "/revealed-cer", "/sign-bill"})
public class CerFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {

    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws ServletException, IOException {
        HttpServletResponse response1 = (HttpServletResponse) response;
        User user = (User) SessionUntil.get((HttpServletRequest) request, Variable.Global.USER.toString());
        if (user == null) {
            response1.sendRedirect("/home#show");
        } else {
            chain.doFilter(request, response);
        }
    }

    @Override
    public void destroy() {

    }
}
>>>>>>> Stashed changes
