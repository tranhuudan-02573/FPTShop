package vn.edu.hcmuaf.fit.controller.admin.user;

import com.google.gson.Gson;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.controller.api.users.UserDAO;
import vn.edu.hcmuaf.fit.helper.s3.S3Uploader;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@WebServlet(urlPatterns = {"/admin/users/edit-avatar"})
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10,      // 10MB
        maxRequestSize = 1024 * 1024 * 50)   // 50MB
public class EditAvatar extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {

            User user = (User) SessionUntil.get(request, Variable.Global.ADMIN.toString());

            Part part = request.getPart("avatar");

            System.out.println("Name: " + part.getName());
            System.out.println("Content Type: " + part.getContentType());
            System.out.println("Size: " + part.getSize());
            System.out.println("Submitted File Name: " + part.getSubmittedFileName());


//            FileManage fileManage = new FileManage();
//            String folder = request.getServletContext().getRealPath("/assets/images/user");
//            String filename = null;
//            if (part.getSize() != 0) {
//                if (user.getAvatar() != null && !user.getAvatar().isEmpty()) {
//
//                    fileManage.delete(user.getAvatar().substring(user.getAvatar().indexOf("/assets/images/user/")), folder);
//
//                }
//                filename = fileManage.upLoad(part, folder);
//            }
//            if (filename != null) {
//                user.setAvatar("/assets/images/user/" + filename);
//            }

            Map<String, String> map = new HashMap<>();
            map.put("acl", "public-read");
            map.put("author", user.getName());
            map.put("version", "1.0.0.0");
            map.put("name", part.getName());
            map.put("filename", part.getSubmittedFileName());
            System.out.println(S3Uploader.getObjectKeyName(user.getAvatar()));
            S3Uploader.deleteObject(S3Uploader.getObjectKeyName(user.getAvatar()));
            String path = S3Uploader.uploadFile(part, "user/" + part.getSubmittedFileName(), part.getContentType(), map);
            user.setAvatar(path);
            new UserDAO().updateAvatar(user);
            SessionUntil.set(request, Variable.Global.ADMIN.toString(), user);
            String json = new Gson().toJson(path);
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write(json);
        } catch (Exception e) {
            System.out.println(e.getMessage());
        }
    }
}
