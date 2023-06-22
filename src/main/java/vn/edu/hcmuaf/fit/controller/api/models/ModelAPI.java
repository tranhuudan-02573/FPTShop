package vn.edu.hcmuaf.fit.controller.api.models;

import com.fasterxml.jackson.databind.ObjectMapper;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.helper.s3.S3Uploader;
import vn.edu.hcmuaf.fit.until.HttpUtil;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet(value = "/admin/api/model")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10,      // 10MB
        maxRequestSize = 1024 * 1024 * 50)
public class ModelAPI extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        String id = request.getParameter("id");

        if (id != null) {
            Model users = new ModelDAO().get(" and id= " + id, Model.class, null).get();
            mapper.writeValue(response.getOutputStream(), users);
        } else
            mapper.writeValue(response.getOutputStream(), "{}");

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action.equals("create")) {
            User user = (User) SessionUntil.get(request, Variable.Global.ADMIN.toString());

            String brandId = request.getParameter("brandId");
            String name = request.getParameter("name");
            if (new ModelDAO().get(" and name='" + name + "'", Model.class, null).orElse(null) != null) {
                request.setAttribute("brandId", brandId);
                List<String> errors = new ArrayList<>();
                errors.add("Tên đã tồn tại");
                request.setAttribute("errors", errors);
                request.getRequestDispatcher("/views/admin/manage/model/index.jsp").forward(request, response);
            } else {
                Part pa = request.getPart("avatar");
                Model model = new Model();
                Map<String, String> map = new HashMap<>();
                map.put("acl", "public-read");
                map.put("author", user.getName());
                map.put("version", "1.0.0.0");
                map.put("name", pa.getName());
                map.put("filename", pa.getSubmittedFileName());
                String path = S3Uploader.uploadFile(pa, "phone/model/" + pa.getSubmittedFileName(), pa.getContentType(), map);
                model.setImg(path);
                model.setName(name);
                model.setBrandId(Integer.parseInt(brandId));

                new ModelDAO().insertModel(model);
                SessionUntil.set(request, "message", "Thêm thành công");
                SessionUntil.set(request, "type", "success");
                response.sendRedirect("/admin/manage/phone/model");
            }
        } else if (action.equals("edit")) {
            User user = (User) SessionUntil.get(request, Variable.Global.ADMIN.toString());

            String ids = request.getParameter("id");
            Model model = new ModelDAO().get(" and id = " + ids, Model.class, null).get();

            String brandId = request.getParameter("brandId");
            String name = request.getParameter("name");
            if (!name.equals(model.getName()) && new ModelDAO().get(" and name='" + name + "'", Model.class, null).orElse(null) != null) {
                request.getRequestDispatcher("/views/admin/manage/model/index.jsp").forward(request, response);
            } else {
                Part pa = request.getPart("avatar");
                if (pa != null) {
                    S3Uploader.deleteObject(S3Uploader.getObjectKeyName3(model.getImg()));
                    Map<String, String> map = new HashMap<>();
                    map.put("acl", "public-read");
                    map.put("author", user.getName());
                    map.put("version", "1.0.0.0");
                    map.put("name", pa.getName());
                    map.put("filename", pa.getSubmittedFileName());
                    String path = S3Uploader.uploadFile(pa, "phone/model/" + pa.getSubmittedFileName(), pa.getContentType(), map);
                    model.setImg(path);

                }
                model.setName(name);
                model.setBrandId(Integer.parseInt(brandId));

                new ModelDAO().updateModel(model);
                SessionUntil.set(request, "message", "Chỉnh sửa thành công");
                SessionUntil.set(request, "type", "success");
                response.sendRedirect("/admin/manage/phone/model");
            }
        }


    }

    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        Model model = HttpUtil.of(request.getReader()).toModel(Model.class);
        new ModelDAO().deleteModel(model);
        mapper.writeValue(response.getOutputStream(), model);
    }

}
