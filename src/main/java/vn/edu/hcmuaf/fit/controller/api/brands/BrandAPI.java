package vn.edu.hcmuaf.fit.controller.api.brands;

import com.fasterxml.jackson.databind.ObjectMapper;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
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

@WebServlet(value = "/admin/api/brand")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10,      // 10MB
        maxRequestSize = 1024 * 1024 * 50)
public class BrandAPI extends HttpServlet {

    AbstractDAO<Brand> brandAbstractDAO = new AbstractDAO<>("brands");

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        String id = request.getParameter("id");

        if (id != null) {
            Brand users = new BrandDAO().get(" and id= " + id, Brand.class, null).get();
            mapper.writeValue(response.getOutputStream(), users);
        } else
            mapper.writeValue(response.getOutputStream(), "{}");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) SessionUntil.get(request, Variable.Global.ADMIN.toString());
        String action = request.getParameter("action");

        if (action.equals("create")) {
            String name = request.getParameter("name");
            String country = request.getParameter("country");
            if (new BrandDAO().get(" and name='" + name + "'", Brand.class, null).orElse(null) != null) {
                request.setAttribute("country", country);
                List<String> errors = new ArrayList<>();
                errors.add("Tên thương hiệu đã tồn tại");
                request.setAttribute("errors", errors);
                request.getRequestDispatcher("/views/admin/manage/brand/index.jsp").forward(request, response);
            } else {
                Part pa = request.getPart("avatar");
                Brand model = new Brand();
                Map<String, String> map = new HashMap<>();
                map.put("acl", "public-read");
                map.put("author", user.getName());
                map.put("version", "1.0.0.0");
                map.put("name", pa.getName());
                map.put("filename", pa.getSubmittedFileName());
                String path = S3Uploader.uploadFile(pa, "phone/brand/" + pa.getSubmittedFileName(), pa.getContentType(), map);
                model.setLogo(path);
                model.setName(name);
                model.setCountry(country);

                new BrandDAO().insertBrand(model);
                SessionUntil.set(request, "message", "Thêm thành công");
                SessionUntil.set(request, "type", "success");
                response.sendRedirect("/admin/manage/phone/brand");
            }
        } else if (action.equals("edit")) {
            String id = request.getParameter("id");
            String name = request.getParameter("name");
            String country = request.getParameter("country");
            Brand model = new BrandDAO().get(" and id=" + id, Brand.class, null).get();
            if (!model.getName().equals(name) && new BrandDAO().get(" and name='" + name + "'", Brand.class, null).orElse(null) != null) {
                request.setAttribute("country", country);
                List<String> errors = new ArrayList<>();
                errors.add("Tên thương hiệu đã tồn tại");
                request.setAttribute("errors", errors);
                request.getRequestDispatcher("/views/admin/manage/brand/edit.jsp").forward(request, response);
            } else {
                Part pa = request.getPart("avatar");
                if (pa != null) {
                    S3Uploader.deleteObject(S3Uploader.getObjectKeyName4(model.getLogo()));
                    Map<String, String> map = new HashMap<>();
                    map.put("acl", "public-read");
                    map.put("author", user.getName());
                    map.put("version", "1.0.0.0");
                    map.put("name", pa.getName());
                    map.put("filename", pa.getSubmittedFileName());
                    String path = S3Uploader.uploadFile(pa, "phone/brand/" + pa.getSubmittedFileName(), pa.getContentType(), map);
                    model.setLogo(path);
                }

                model.setName(name);
                model.setCountry(country);

                new BrandDAO().updateBrand(model);
                SessionUntil.set(request, "message", "Chỉnh sửa thành công");
                SessionUntil.set(request, "type", "success");
                response.sendRedirect("/admin/manage/phone/brand");
            }
        }
    }

    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        Brand newModel = HttpUtil.of(request.getReader()).toModel(Brand.class);
        new BrandDAO().updateBrand(newModel);
        mapper.writeValue(response.getOutputStream(), newModel);
    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        Brand newModel = HttpUtil.of(request.getReader()).toModel(Brand.class);
        new BrandDAO().deleteBrand(newModel);
        mapper.writeValue(response.getOutputStream(), "{}");

    }

}
