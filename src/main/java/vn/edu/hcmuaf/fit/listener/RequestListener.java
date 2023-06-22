package vn.edu.hcmuaf.fit.listener;

import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.model.common.Log;
import vn.edu.hcmuaf.fit.until.RequestUtil;

import javax.servlet.ServletRequestEvent;
import javax.servlet.ServletRequestListener;
import javax.servlet.annotation.WebListener;
import javax.servlet.http.HttpServletRequest;

@WebListener
public class RequestListener implements ServletRequestListener {

    @Override
    public void requestInitialized(ServletRequestEvent sre) {
        HttpServletRequest request = (HttpServletRequest) sre.getServletRequest();
        RequestUtil.setRequest(request);
    }

    @Override
    public void requestDestroyed(ServletRequestEvent sre) {
        RequestUtil.removeRequest();
    }
}