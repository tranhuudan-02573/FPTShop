package vn.edu.hcmuaf.fit.controller.admin.manage.phone;

import vn.edu.hcmuaf.fit.common.LogDAO;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.controller.api.caps.Cap;
import vn.edu.hcmuaf.fit.controller.api.caps.CapDAO;
import vn.edu.hcmuaf.fit.controller.api.imageColor.ImageColor;
import vn.edu.hcmuaf.fit.controller.api.imageColor.ImageColorDAO;
import vn.edu.hcmuaf.fit.controller.api.images.Image;
import vn.edu.hcmuaf.fit.controller.api.images.ImageDAO;
import vn.edu.hcmuaf.fit.controller.api.nhapxuat.chitietnhap.ImportInvoiceDetail;
import vn.edu.hcmuaf.fit.controller.api.nhapxuat.chitietnhap.ImportInvoiceDetailDAO;
import vn.edu.hcmuaf.fit.controller.api.phoneCap.PhoneCap;
import vn.edu.hcmuaf.fit.controller.api.phoneCap.PhoneCapDAO;
import vn.edu.hcmuaf.fit.controller.api.phoneColor.PhoneColor;
import vn.edu.hcmuaf.fit.controller.api.phoneColor.PhoneColorDAO;
import vn.edu.hcmuaf.fit.controller.api.phoneEndow.PhoneEndow;
import vn.edu.hcmuaf.fit.controller.api.phoneEndow.PhoneEndowDAO;
import vn.edu.hcmuaf.fit.controller.api.phonePromot.PhonePromot;
import vn.edu.hcmuaf.fit.controller.api.phonePromot.PhonePromotDAO;
import vn.edu.hcmuaf.fit.controller.api.phoneSpec.PhoneSpec;
import vn.edu.hcmuaf.fit.controller.api.phoneSpec.PhoneSpecDAO;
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
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet(urlPatterns = {"/admin/manage/phone/create"})
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10,      // 10MB
        maxRequestSize = 1024 * 1024 * 50)
public class CreateHandle extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/views/admin/manage/phone/create.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) SessionUntil.get(request, Variable.Global.ADMIN.toString());
        String name = request.getParameter("name");
        String desc = request.getParameter("desc");
        String content = request.getParameter("content");
        String weight = request.getParameter("weight");
        String height = request.getParameter("height");
        String length = request.getParameter("length");
        String width = request.getParameter("width");
        String brandId = request.getParameter("brandId");
        String modelId = request.getParameter("modelId");
        String capId = request.getParameter("capId");
        String isnew = request.getParameter("isnew");
        String screen = request.getParameter("screen");
        String chip = request.getParameter("chip");
        String pin = request.getParameter("pin");
        String storage = request.getParameter("storage");
        String installment = request.getParameter("installment");
        String enable = request.getParameter("enable");
        String colorId = request.getParameter("colorId");
        String saleId = request.getParameter("saleId");
        String promotId = request.getParameter("promotId");
        String endowId = request.getParameter("endowId");
        Part thumnail = request.getPart("thumbnail");
        Part thumnail2 = request.getPart("thumbnail2");
        // Tiếp tục xử lý các tham số khác theo yêu cầu của bạ
        Part images = request.getPart("image");

        List<String> error = new ArrayList<>();


        if (new PhoneDAO().get(" and name  = '" + name + "'", Phone.class, null).orElse(null) != null) {
            request.setAttribute("desc", desc);
            request.setAttribute("content", content);
            request.setAttribute("weight", weight);
            request.setAttribute("weight", weight);
            request.setAttribute("weight", weight);
            request.setAttribute("chip", chip);
            request.setAttribute("screen", screen);
            request.setAttribute("storage", storage);
            request.setAttribute("pin", pin);
            request.setAttribute("weight", weight);
            request.setAttribute("length", length);
            request.setAttribute("height", height);
            request.setAttribute("width", width);
            request.setAttribute("brandId", brandId);
            request.setAttribute("modelId", modelId);
            request.setAttribute("capId", capId);
            if (installment != null) request.setAttribute("installment", installment);
            request.setAttribute("colorId", colorId);
            request.setAttribute("saleId", saleId);
            if (isnew != null) request.setAttribute("isnew", isnew);
            error.add("tên điện thoại đã tồn tại");
            request.setAttribute("errors2", error);
            new LogDAO().saveLogInfoAdmin(request, String.format("Tên điện thoại %s đã tồn tại", name), CreateHandle.class);
            request.getRequestDispatcher("/views/admin/manage/phone/create.jsp").forward(request, response);
        } else {
            Phone phone = new Phone();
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
            phone.setAvgstar(0.0);
            Map<String, String> map = new HashMap<>();
            map.put("acl", "public-read");
            map.put("author", user.getName());
            map.put("version", "1.0.0.0");
            map.put("name", thumnail.getName());
            map.put("filename", thumnail.getSubmittedFileName());
            String path = S3Uploader.uploadFile(thumnail, "phone/thumbnail/" + thumnail.getSubmittedFileName(), thumnail.getContentType(), map);
            phone.setThumbnail(path);
            phone.setCreated_by(user.getId());
            phone.setIsDelete(false);
            int id = new PhoneDAO().savePhone(phone);

            PhoneCap phoneCap = new PhoneCap();
            phoneCap.setPhoneId(id);
            phoneCap.setCapId(Integer.parseInt(capId));
            phoneCap.setPriceOr(0);
            phoneCap.setPriceSale(0);
            phoneCap.setQuantity(1);
            phoneCap.setAgencyId(1);
            phoneCap.setStatus("đã hết hàng");


            PhoneSpec ps = new PhoneSpec();
            ps.setPhoneId(id);
            ps.setValue(chip);
            ps.setSpecId(1);

            new PhoneSpecDAO().insertPhoneSpec(ps);

            PhoneSpec ps2 = new PhoneSpec();
            ps2.setPhoneId(id);
            ps2.setValue(screen);
            ps2.setSpecId(2);
            new PhoneSpecDAO().insertPhoneSpec(ps2);

            PhoneSpec ps3 = new PhoneSpec();
            ps3.setPhoneId(id);
            ps3.setValue(pin);
            ps3.setSpecId(3);
            new PhoneSpecDAO().insertPhoneSpec(ps3);
            PhoneSpec ps4 = new PhoneSpec();
            ps4.setPhoneId(id);
            ps4.setValue(storage);
            ps4.setSpecId(4);
            new PhoneSpecDAO().insertPhoneSpec(ps4);
            if (Integer.parseInt(promotId) != 0) {
                PhonePromot pp = new PhonePromot();
                pp.setPhoneId(id);
                pp.setPromotId(Integer.parseInt(promotId));

                new PhonePromotDAO().insertPhonePromot(pp);
            }
            if (Integer.parseInt(endowId) != 0) {
                PhoneEndow pp2 = new PhoneEndow();
                pp2.setPhoneId(id);
                pp2.setEndowId(Integer.parseInt(endowId));
                new PhoneEndowDAO().insertPhonePromot(pp2);

            }
            PhoneSpec ps5 = new PhoneSpec();
            ps5.setPhoneId(id);
            ps5.setValue(new CapDAO().get(" and id = " + capId, Cap.class, null).get().getName());
            ps5.setSpecId(8);
            new PhoneSpecDAO().insertPhoneSpec(ps5);


            PhoneColor phoneColor = new PhoneColor();
            phoneColor.setPhoneId(id);
            phoneColor.setColorId(Integer.parseInt(colorId));
            Map<String, String> map2 = new HashMap<>();
            map.put("acl", "public-read");
            map.put("author", user.getName());
            map.put("version", "1.0.0.0");
            map.put("name", thumnail2.getName());
            map.put("filename", thumnail2.getSubmittedFileName());
            String path2 = S3Uploader.uploadFile(thumnail2, "phone/color/thumbnail/" + thumnail2.getSubmittedFileName(), thumnail2.getContentType(), map2);
            int id2 = new PhoneColorDAO().savePhoneColor(phoneColor);
            Map<String, String> map3 = new HashMap<>();
            map.put("acl", "public-read");
            map.put("author", user.getName());
            map.put("version", "1.0.0.0");
            map.put("name", images.getName());
            map.put("filename", images.getSubmittedFileName());
            String imagesl = S3Uploader.uploadFile(images, "phone/images/" + images.getSubmittedFileName(), thumnail2.getContentType(), map2);

            Image im = new Image();
            im.setLink(imagesl);
            im.setName(name);
            im.setPhoneId(id);
            new ImageDAO().insertImage(im);

            ImageColor imageColor = new ImageColor();
            imageColor.setPhone_colorId(id2);
            imageColor.setLink(path2);
            imageColor.setName(thumnail2.getName());

            new ImageColorDAO().save(imageColor);

            new PhoneCapDAO().save(phoneCap);
//            if(Integer.parseInt(saleId)!=0)new PhoneCapDAO().update("update phone_cap set priceSale = "++" where priceSale is not null and capId = "+capId,null);

            ImportInvoiceDetail ii = new ImportInvoiceDetail();
            ii.setPhoneId(id);
            ii.setTotal(50);
            ii.setImport_invoiceId(4);
            ii.setPrice(5000000);
            ii.setCapId(Integer.parseInt(capId));
            new ImportInvoiceDetailDAO().save(ii);


            SessionUntil.set(request, "type", "success");
            SessionUntil.set(request, "message", "đã thêm thành công");
            new LogDAO().saveLogInfoAdmin(request, String.format("Điện thoại %s đã cập nhật thành công", phone.getName()), CreateHandle.class);

            response.sendRedirect("/admin/manage/phone?id=" + id);
            // thiếu bỏ attribute lỗi
            // thiếu cho upload multifile trong phone color

        }
    }
}
