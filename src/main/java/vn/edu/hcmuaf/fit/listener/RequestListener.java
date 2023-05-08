package vn.edu.hcmuaf.fit.listener;

import javax.servlet.ServletRequestEvent;
import javax.servlet.ServletRequestListener;
import javax.servlet.annotation.WebListener;
import javax.servlet.http.HttpServletRequest;

@WebListener
public class RequestListener implements ServletRequestListener {

    @Override
    public void requestInitialized(ServletRequestEvent sre) {
        HttpServletRequest request = (HttpServletRequest) sre.getServletRequest();
        request.getSession().getServletContext().setAttribute("currentRequest", request);
    }

    @Override
    public void requestDestroyed(ServletRequestEvent sre) {
        sre.getServletContext().removeAttribute("currentRequest");
    }
}
