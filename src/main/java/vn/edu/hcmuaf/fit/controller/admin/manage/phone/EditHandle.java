package vn.edu.hcmuaf.fit.controller.admin.manage.phone;

import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.controller.api.phones.Phone;
import vn.edu.hcmuaf.fit.controller.api.phones.PhoneDAO;
import vn.edu.hcmuaf.fit.controller.api.users.User;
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
import java.util.*;

@WebServlet(urlPatterns = {"/admin/manage/phone/edit"})
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10,      // 10MB
        maxRequestSize = 1024 * 1024 * 50)

public class EditHandle extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        request.getRequestDispatcher("/views/admin/manage/phone/edit.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) SessionUntil.get(request, Variable.Global.ADMIN.toString());
        String idd = request.getParameter("id");
        String name = request.getParameter("name");
        String desc = request.getParameter("desc");
        String content = request.getParameter("content");
        String weight = request.getParameter("weight");
        String height = request.getParameter("height");
        String length = request.getParameter("length");
        String width = request.getParameter("width");
        String brandId = request.getParameter("brandId");
        String modelId = request.getParameter("modelId");
        String isnew = request.getParameter("isnew");
        String installment = request.getParameter("installment");
        String enable = request.getParameter("enable");
        String saleId = request.getParameter("saleId");
        Part thumnail = request.getPart("thumbnail");
        // Tiếp tục xử lý các tham số khác theo yêu cầu của bạn
        List<String> error = new ArrayList<>();
        Phone phone = new PhoneDAO().get(" and id = " + idd, Phone.class, null).get();
        if (!Objects.equals(phone.getName(), name) && new PhoneDAO().get(" and name  = '" + name + "'", Phone.class, null).orElse(null) != null) {
            request.setAttribute("desc", desc);
            request.setAttribute("content", content);
            request.setAttribute("weight", weight);
            request.setAttribute("length", length);
            request.setAttribute("height", height);
            request.setAttribute("width", width);
            request.setAttribute("brandId", brandId);
            request.setAttribute("modelId", modelId);
            if (installment != null) request.setAttribute("installment", installment);
            request.setAttribute("saleId", saleId);
            if (isnew != null) request.setAttribute("isnew", isnew);
            error.add("tên điện thoại đã tồn tại");
            request.setAttribute("errors2", error);
            new LogDAO().saveLogInfoAdmin(request,String.format("Tên điện thoại %s đã tồn tại", name), EditHandle.class);
            request.getRequestDispatcher("/views/admin/manage/phone/edit.jsp").forward(request, response);
        } else {

            phone.setName(name);
            phone.setDesc(desc);
            phone.setContent(content);
            phone.setWeight(Double.parseDouble(weight));
            phone.setLength(Double.parseDouble(length));
            phone.setWidth(Double.parseDouble(width));
            phone.setHeight(Double.parseDouble(height));
            phone.setBrandId(Integer.parseInt(brandId));
            phone.setModelId(Integer.parseInt(modelId) != 0 ? Integer.parseInt(modelId) : null);
            phone.setInstallment(installment != null ? Boolean.parseBoolean(installment) : false);
            phone.setEnable(enable != null ? Boolean.parseBoolean(installment) : false);
            phone.setIsNew(isnew != null ? Boolean.parseBoolean(isnew) : false);
            phone.setSaleId(Integer.parseInt(saleId) != 0 ? Integer.parseInt(saleId) : null);

            if (thumnail != null) {
                S3Uploader.deleteObject(S3Uploader.getObjectKeyName2(phone.getThumbnail()));
                Map<String, String> map = new HashMap<>();
                map.put("acl", "public-read");
                map.put("author", user.getName());
                map.put("version", "1.0.0.0");
                map.put("name", thumnail.getName());
                map.put("filename", thumnail.getSubmittedFileName());
                String path = S3Uploader.uploadFile(thumnail, "phone/thumbnail/" + thumnail.getSubmittedFileName(), thumnail.getContentType(), map);
                phone.setThumbnail(path);
            }

            new PhoneDAO().updatePhone(phone);


//            if(Integer.parseInt(saleId)!=0)new PhoneCapDAO().update("update phone_cap set priceSale = "++" where priceSale is not null and capId = "+capId,null);

            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "đã cập nhật thành công");
            new LogDAO().saveLogInfoAdmin(request,String.format("Điện thoại %s đã cập nhật thành công", phone.getName()),EditHandle.class);
            response.sendRedirect("/admin/manage/phone?id=" + idd);

        }
    }
}
