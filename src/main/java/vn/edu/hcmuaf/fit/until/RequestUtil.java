package vn.edu.hcmuaf.fit.until;

import javax.servlet.http.HttpServletRequest;

public class RequestUtil {
    private static final ThreadLocal<HttpServletRequest> requestHolder = new ThreadLocal<>();

    public static HttpServletRequest getRequest() {
        return requestHolder.get();
    }

    public static void setRequest(HttpServletRequest request) {
        requestHolder.set(request);
    }

    public static void removeRequest() {
        requestHolder.remove();
    }
}