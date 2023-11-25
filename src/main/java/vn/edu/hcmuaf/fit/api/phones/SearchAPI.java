package vn.edu.hcmuaf.fit.api.phones;

import org.json.JSONArray;
import org.json.JSONObject;
import vn.edu.hcmuaf.fit.api.brands.Brand;
import vn.edu.hcmuaf.fit.api.brands.BrandDAO;
import vn.edu.hcmuaf.fit.api.models.Model;
import vn.edu.hcmuaf.fit.api.models.ModelDAO;
import vn.edu.hcmuaf.fit.api.phoneCap.PhoneCap;
import vn.edu.hcmuaf.fit.api.phoneCap.PhoneCapDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

import static vn.edu.hcmuaf.fit.constant.Variable.Global.PHONE_CAP;

@WebServlet(urlPatterns = {"/api/search"})
public class SearchAPI extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String key = request.getParameter("key");
        List<PhoneCap> phones = PhoneCapDAO.getInstance().list(" and phones.name like '%" + key + "%' or caps.cap like '%" + key + "%' limit 4", PhoneCap.class, null, null, null, PHONE_CAP);
        List<Brand> brands = BrandDAO.getInstance().list(" and name like '%" + key + "%' limit 4 ", Brand.class, null, null, null, null);
        List<Model> models = ModelDAO.getInstance().list(" and name like '%" + key + "%' limit 4", Model.class, null, null, null, null);
        JSONObject jsonObject = new JSONObject();
        jsonObject.put("length", phones.size());
        jsonObject.put("key", key);
        JSONObject result = new JSONObject();
        JSONObject result2 = new JSONObject();

        JSONArray jsonArray = new JSONArray();
        JSONArray jsonPhone = new JSONArray();
        JSONArray jsonArrayBrand = new JSONArray();
        JSONArray jsonArrayModel = new JSONArray();
        if (!phones.isEmpty()) {
            Set<Integer> ids = new HashSet<>();

            for (PhoneCap pc : phones
            ) {
                ids.add(pc.getPhoneId());
                JSONObject result3 = new JSONObject();
                result3.put("id", pc.getPhoneId());
                result3.put("capId", pc.getCapId());
                result3.put("img", pc._phone().getThumbnail());
                result3.put("name", pc.buildName());
                result3.put("priceOr", pc.getPriceOr());
                result3.put("priceSale", pc.getPriceSale());
                jsonPhone.put(result3);

            }

            for (Integer id : ids
            ) {
                Phone pp = PhoneDAO.getInstance()
                        .get(" and id = " + id, Phone.class, null).get();
                jsonArray.put(pp.getName());
            }
            for (PhoneCap p : phones
            ) {
                jsonArray.put(p.buildName());
            }
        }

        for (Brand br : brands
        ) {
            JSONObject jsonObject1 = new JSONObject();
            jsonObject1.put("name", br.getName());
            jsonObject1.put("id", br.getId());
            jsonArrayBrand.put(jsonObject1);
        }

        for (Model md : models
        ) {
            JSONObject jsonObject1 = new JSONObject();
            jsonObject1.put("name", md.getName());
            jsonObject1.put("id", md.getId());
            jsonObject1.put("brandId", md.getBrandId());
            jsonArrayModel.put(jsonObject1);

        }


        result2.put("length", models.size());
        result2.put("data", jsonArrayModel);

        result.put("str", jsonArray);


        result.put("brands", jsonArrayBrand);
        result.put("models", result2);
        result.put("phones", jsonPhone);
        jsonObject.put("data", result);

        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json");
        response.getWriter().write(jsonObject.toString());
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws
            ServletException, IOException {

    }
}