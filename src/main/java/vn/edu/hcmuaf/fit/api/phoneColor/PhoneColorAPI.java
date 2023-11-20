package vn.edu.hcmuaf.fit.api.phoneColor;

import com.fasterxml.jackson.databind.ObjectMapper;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.api.imageColor.ImageColor;
import vn.edu.hcmuaf.fit.api.imageColor.ImageColorDAO;
import vn.edu.hcmuaf.fit.api.users.User;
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

@WebServlet(value = "/api/phone-color")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10,      // 10MB
        maxRequestSize = 1024 * 1024 * 50)
public class PhoneColorAPI extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        String id = request.getParameter("phoneId");
        String id2 = request.getParameter("colorId");

        if (id != null && id2 != null) {
            PhoneColor permissionAction = PhoneColorDAO.getInstance().get(" and phoneId=" + id + " and colorId=" + id2, PhoneColor.class, null).get();
            mapper.writeValue(response.getOutputStream(), permissionAction);
        } else
            mapper.writeValue(response.getOutputStream(), "{}");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {


        User user = (User) SessionUntil.get(request, Variable.Global.ADMIN.toString());

        String phoneId = request.getParameter("phoneId");
        String colorId = request.getParameter("colorId");
        List<Part> images = (List<Part>) request.getParts();
        System.out.println(images.size());
        PhoneColor pc = new PhoneColor();
        pc.setPhoneId(Integer.parseInt(phoneId));
        pc.setColorId(Integer.parseInt(colorId));
        int id = PhoneColorDAO.getInstance().savePhoneColor(pc);
        for (int i = 0; i < images.size(); i++
        ) {
            if (images.get(i).getSubmittedFileName() != null) {
                Map<String, String> map = new HashMap<>();
                map.put("acl", "public-read");
                map.put("author", user.getName());
                map.put("version", "1.0.0.0");
                map.put("name", images.get(i).getName());
                map.put("filename", images.get(i).getSubmittedFileName());
                String path = S3Uploader.uploadFile(images.get(i), "phone/color/" + images.get(i).getSubmittedFileName(), images.get(i).getContentType(), map);
                ImageColor ic = new ImageColor();
                ic.setPhone_colorId(id);
                ic.setName(images.get(i).getName());
                ic.setLink(path);

                new ImageColorDAO().save(ic);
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

        PhoneColor permissionAction = HttpUtil.of(request.getReader()).toModel(PhoneColor.class);
        if (PhoneColorDAO.getInstance().updatePhoneColor(permissionAction)) {
            mapper.writeValue(response.getOutputStream(), permissionAction);
        } else {
            mapper.writeValue(response.getOutputStream(), "{}");
        }

    }

    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        ObjectMapper mapper = new ObjectMapper();
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        PhoneColor permissionAction = HttpUtil.of(request.getReader()).toModel(PhoneColor.class);
        PhoneColorDAO.getInstance().deleteColor(permissionAction);
        mapper.writeValue(response.getOutputStream(), "{}");
    }

}
