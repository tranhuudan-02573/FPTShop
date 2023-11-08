package vn.edu.hcmuaf.fit.until;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class MessageUtil {

    public static void showMessage(HttpServletRequest request, HttpServletResponse response, String type, String title, String message) throws IOException {
        SessionUntil.set(request, "message", message);
        SessionUntil.set(request, "type", type);
        SessionUntil.set(request, "title", title);
    }
}
