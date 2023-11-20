package vn.edu.hcmuaf.fit.api.images;

import com.fasterxml.jackson.databind.ObjectMapper;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.api.users.User;
import vn.edu.hcmuaf.fit.helper.FileManage;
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
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet(value = "/api/image")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10,      // 10MB
        maxRequestSize = 1024 * 1024 * 50)
public class ImageAPI extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        String id = request.getParameter("id");

        if (id != null) {
            Image users = ImageDAO.getInstance().get(" and id= " + id, Image.class, null).get();
            mapper.writeValue(response.getOutputStream(), users);
        } else
            mapper.writeValue(response.getOutputStream(), "{}");
    }

    @Override

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        User user = (User) SessionUntil.get(request, Variable.Global.ADMIN.toString());

        String phoneId = request.getParameter("phoneId");
        String name = request.getParameter("name");
        List<Part> images = (List<Part>) request.getParts();
        for (Part pa : images
        ) {
            if (pa.getSubmittedFileName() != null) {
                Image image = new Image();
                image.setPhoneId(Integer.parseInt(phoneId));
                image.setName(name);
                Map<String, String> map = new HashMap<>();
                map.put("acl", "public-read");
                map.put("author", user.getName());
                map.put("version", "1.0.0.0");
                map.put("name", pa.getName());
                map.put("filename", pa.getSubmittedFileName());
                String path = S3Uploader.uploadFile(pa, "phone/images/" + pa.getSubmittedFileName(), pa.getContentType(), map);
                image.setLink(path);
                ImageDAO.getInstance().insertImage(image);
            }
        }


        request.setCharacterEncoding("UTF-8");
        response.getWriter().write("success");
    }

    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        Part part = request.getPart("link");
        String id = request.getParameter("id");
        String des = request.getParameter("desc");

        Image image = ImageDAO.getInstance().get(" and id = " + id, Image.class, null).get();
        FileManage fileManage = new FileManage();
        String folder = request.getServletContext().getRealPath("/assets/images/phone");
        String filename = null;
        if (part.getSize() != 0) {
            if (image.getLink() != null && !image.getLink().isEmpty()) {
                fileManage.delete(image.getLink().split("/")[4], folder);
            }
            filename = fileManage.upLoad(part, folder);
        }
        if (filename != null) {
            image.setLink("/assets/images/phone/" + filename);
        }
//        image.setDesc(des);
        ImageDAO.getInstance().updateImage(image);
        mapper.writeValue(response.getOutputStream(), "");
    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        Image image = HttpUtil.of(request.getReader()).toModel(Image.class);
        FileManage fileManage = new FileManage();
        String folder = request.getServletContext().getRealPath("/assets/images/phone");
        try {
            fileManage.delete(image.getLink().split("/")[4], folder);
        } catch (Exception e) {
        }
        ImageDAO.getInstance().deleteImage(image);
        mapper.writeValue(response.getOutputStream(), "");
    }

}
