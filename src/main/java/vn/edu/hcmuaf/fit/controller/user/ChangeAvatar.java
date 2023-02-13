package vn.edu.hcmuaf.fit.controller.user;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "ChangeAvatar", value = "/ChangeAvatar")
public class ChangeAvatar extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//        String idString = request.getParameter("id");
//        if (idString == null) {
//            response.sendRedirect("/admin/users");
//        }
//        try {
//            int id = Integer.parseInt(idString);
//            UserDBContext userDB = new UserDBContext();
//            Validate validate = new Validate();
//            Part part = validate.getFieldAjaxFile(request, "avatar", true);
//            FileManage fileManage = new FileManage();
//            String folder = request.getServletContext().getRealPath("/assets/images/user");
//            String filename = null;
//            User user = userDB.get(id);
//            if (part.getSize() != 0) {
//                if (user.getAvatar() != null && !user.getAvatar().isEmpty()) {
//                    fileManage.delete(user.getAvatar(), folder);
//                }
//                filename = fileManage.upLoad(part, folder);
//            }
//            if (filename != null) {
//                user.setAvatar(filename);
//            }
//            Timestamp updated_at = new Timestamp(System.currentTimeMillis());
//            user.setUpdated_at(updated_at);
//            userDB.updateAvatar(user);
//            String json = new Gson().toJson(user);
//            response.setContentType("application/json");
//            response.setCharacterEncoding("UTF-8");
//            response.getWriter().write(json);
//        } catch (Exception e) {
//            String json = new Gson().toJson(e);
//            response.setContentType("application/json");
//            response.setCharacterEncoding("UTF-8");
//            response.getWriter().write(json);
//        }
    }
}
