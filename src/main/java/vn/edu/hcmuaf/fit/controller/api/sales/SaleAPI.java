package vn.edu.hcmuaf.fit.controller.api.sales;

import com.fasterxml.jackson.databind.ObjectMapper;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.controller.api.brands.Brand;
import vn.edu.hcmuaf.fit.controller.api.brands.BrandDAO;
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
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet(value = "/admin/api/sale")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10,      // 10MB
        maxRequestSize = 1024 * 1024 * 50)
public class SaleAPI extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        String id = request.getParameter("id");

        if (id != null) {
            Sale users = new SaleDAO().get(" and id= " + id, Sale.class, null).get();
            mapper.writeValue(response.getOutputStream(), users);
        } else mapper.writeValue(response.getOutputStream(), "{}");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        User user = (User) SessionUntil.get(request, Variable.Global.ADMIN.toString());
        if (action.equals("create")) {

            String name = request.getParameter("name");
            String desc = request.getParameter("desc");
            String start_at = request.getParameter("start_at");
            String end_at = request.getParameter("end_at");
            String value = request.getParameter("value");
            Part pa = request.getPart("avatar");


            if (new SaleDAO().get(" and name='" + name + "'", Sale.class, null).orElse(null) != null) {
                request.setAttribute("desc", desc);
                request.setAttribute("start_at", start_at);
                request.setAttribute("end_at", end_at);
                request.setAttribute("value", value);
                List<String> errors = new ArrayList<>();
                errors.add("Tên sale đã tồn tại");
                request.setAttribute("errors", errors);
                request.getRequestDispatcher("/views/admin/manage/sale/index.jsp").forward(request, response);
            } else {
                Sale model = new Sale();
                Map<String, String> map = new HashMap<>();
                map.put("acl", "public-read");
                map.put("author", user.getName());
                map.put("version", "1.0.0.0");
                map.put("name", pa.getName());
                map.put("filename", pa.getSubmittedFileName());
                String path = S3Uploader.uploadFile(pa, "phone/sale/" + pa.getSubmittedFileName(), pa.getContentType(), map);
                model.setName(name);
                model.setDesc(desc);
                model.setStart_at(Timestamp.valueOf(start_at.replaceAll("T", " ") + ":00"));
                model.setEnd_at(Timestamp.valueOf(end_at.replaceAll("T", " ") + ":00"));
                model.setValue(Integer.parseInt(value));
                model.setImg(path);

                new SaleDAO().insertSale(model);
                SessionUntil.set(request, "message", "Thêm thành công");
                SessionUntil.set(request, "type", "success");
                response.sendRedirect("/admin/manage/phone/sale");
            }

        } else if (action.equals("edit")) {
            Sale sale = new SaleDAO().get(" and id= " + request.getParameter("id"), Sale.class, null).get();

            String name = request.getParameter("name");
            String desc = request.getParameter("desc");
            String start_at = request.getParameter("start_at");
            String end_at = request.getParameter("end_at");
            String value = request.getParameter("value");
            Part pa = request.getPart("avatar");


            if (!sale.getName().equals(name) && new SaleDAO().get(" and name='" + name + "'", Sale.class, null).orElse(null) != null) {
                request.setAttribute("desc", desc);
                request.setAttribute("start_at", start_at);
                request.setAttribute("end_at", end_at);
                request.setAttribute("value", value);
                List<String> errors = new ArrayList<>();
                errors.add("Tên sale đã tồn tại");
                request.setAttribute("errors", errors);
                request.getRequestDispatcher("/views/admin/manage/sale/edit.jsp").forward(request, response);
            } else {
                if (pa != null) {
                    S3Uploader.deleteObject(S3Uploader.getObjectKeyName5(sale.getImg()));
                    Map<String, String> map = new HashMap<>();
                    map.put("acl", "public-read");
                    map.put("author", user.getName());
                    map.put("version", "1.0.0.0");
                    map.put("name", pa.getName());
                    map.put("filename", pa.getSubmittedFileName());
                    String path = S3Uploader.uploadFile(pa, "phone/sale/" + pa.getSubmittedFileName(), pa.getContentType(), map);
                    sale.setImg(path);
                }


                sale.setName(name);
                sale.setDesc(desc);
                sale.setStart_at(Timestamp.valueOf(start_at.replaceAll("T", " ") + ":00"));
                sale.setStart_at(Timestamp.valueOf(start_at.replaceAll("T", " ") + ":00"));
                sale.setEnd_at(Timestamp.valueOf(end_at.replaceAll("T", " ") + ":00"));
                sale.setValue(Integer.parseInt(value));


                new SaleDAO().updateSale(sale);
                SessionUntil.set(request, "message", "Chỉnh sửa thành công");
                SessionUntil.set(request, "type", "success");
                response.sendRedirect("/admin/manage/phone/sale");
            }
        }
    }

    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        Sale sale = HttpUtil.of(request.getReader()).toModel(Sale.class);
        new SaleDAO().updateSale(sale);
        mapper.writeValue(response.getOutputStream(), sale);
    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        Sale sale = HttpUtil.of(request.getReader()).toModel(Sale.class);
        new SaleDAO().deleteSale(sale);
        mapper.writeValue(response.getOutputStream(), sale);
    }

}
