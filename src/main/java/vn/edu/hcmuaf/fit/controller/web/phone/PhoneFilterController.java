package vn.edu.hcmuaf.fit.controller.web.phone;

import vn.edu.hcmuaf.fit.config.logs.LogDAO;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.api.brands.Brand;
import vn.edu.hcmuaf.fit.api.brands.BrandDAO;
import vn.edu.hcmuaf.fit.api.caps.Cap;
import vn.edu.hcmuaf.fit.api.caps.CapDAO;
import vn.edu.hcmuaf.fit.api.models.Model;
import vn.edu.hcmuaf.fit.api.models.ModelDAO;
import vn.edu.hcmuaf.fit.api.phoneSpec.PhoneSpec;
import vn.edu.hcmuaf.fit.api.phoneSpec.PhoneSpecDAO;
import vn.edu.hcmuaf.fit.api.phones.Phone;
import vn.edu.hcmuaf.fit.api.promots.Promot;
import vn.edu.hcmuaf.fit.api.promots.PromotDAO;
import vn.edu.hcmuaf.fit.api.reviews.Review;
import vn.edu.hcmuaf.fit.api.specs.Spec;
import vn.edu.hcmuaf.fit.api.specs.SpecDAO;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.db.JDBiConnector;
import vn.edu.hcmuaf.fit.helper.Statics;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.*;
import java.util.stream.IntStream;

@WebServlet(urlPatterns = {"/phone-filter"})
public class PhoneFilterController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int size = 0;
        String search = request.getParameter("search");
        String pagination = request.getParameter("page");
        String re = "";
        String re2 = "";
        boolean ch = false;

        int paginationnum = 0;
        if (pagination != null) {
            paginationnum = Integer.parseInt(pagination) - 1;
        } else {
            ch = true;
            re2 = "page=1";
        }
        List<Review> productPopular = JDBiConnector.get().withHandle(handle -> {
            return handle.createQuery("SELECT s.phoneId, COUNT(s.phoneId) AS sl\n" +
                            "FROM (\n" +
                            "  SELECT *\n" +
                            "  FROM `reviews`\n" +
                            "  WHERE star >= 4\n" +
                            ") AS s\n" +
                            "GROUP BY s.phoneId\n" +
                            "ORDER BY sl ASC\n" +
                            "LIMIT 10;\n ")
                    .mapToBean(Review.class)
                    .list();
        });
        List<Phone> phones3 = new ArrayList<>();

        for (Review r : productPopular
        ) {
            phones3.add(r._phone());
        }
        request.setAttribute("productPopular", phones3);

        Brand f = null;
        String sql = " and (phones.isDelete is false or phones.isDelete is null) and phones.enable is true ";
        Map<String, List<Object>> map = new HashMap<>();
        List<Cap> capList = new AbstractDAO<Cap>("caps").list("", Cap.class, null, null, null, null);
        List<Promot> promotList = new AbstractDAO<Promot>("promots").list("", Promot.class, null, null, null, null);
        List<PhoneSpec> specRamList = new PhoneSpecDAO().list(" and specId =" + new SpecDAO().get(" and name = 'RAM'", Spec.class, null).get().getId(), PhoneSpec.class, null, null, null, null);
        List<Brand> brandList = new AbstractDAO<Brand>("brands").list("", Brand.class, null, null, null, null);
        Map<String, String[]> priceList = new HashMap<>();
        Map<String, String[]> sortList = new HashMap<>();
        Map<String, String[]> differentList = new HashMap<>();
        differentList.put(" and phones.saleId is not null ", new String[]{"sale", "giảm giá"});
        differentList.put(" and phones.installment is true ", new String[]{"installment", "trả góp"});
        differentList.put(" and phones.isNew is true ", new String[]{"new", "mới"});

        priceList.put("<2000000", new String[]{"0-2", "dưới 2 triệu"});
        priceList.put("between 4000000 and 10000000", new String[]{"4-10", "từ 4 triệu đến 10 triệu",});
        sortList.put("phones.`name` asc ", new String[]{"A-Z", "sắp xếp theo A - Z"});
        sortList.put(" phones.`name` desc ", new String[]{"Z-A", "sắp xếp theo Z - A"});
        sortList.put("phone_cap.priceOr desc ", new String[]{"gia-giam", "sắp xếp theo giá giảm"});
        sortList.put("  phone_cap.priceOr asc ", new String[]{"gia-tang", "sắp xếp theo giá tăng"});
        List<String> keys3 = new ArrayList<>(differentList.keySet());
        List<String> keys2 = new ArrayList<>(sortList.keySet());
        List<String> keys = new ArrayList<>(priceList.keySet());

        String sort = request.getParameter("sort");

        String[] differentCheck = request.getParameterValues("differentCheck");


        String[] brandCheck = request.getParameterValues("brandCheck");
        String[] starCheck = request.getParameterValues("starCheck");
        String[] capCheck = request.getParameterValues("capCheck");
        String[] modelCheck = request.getParameterValues("modelCheck");
        String[] promotCheck = request.getParameterValues("promotCheck");
        String[] ramCheck = request.getParameterValues("ramCheck");
        String[] priceCheck = request.getParameterValues("priceCheck");
        boolean[] brandCheck2 = new boolean[brandList.size()];
        boolean[] starCheck3 = new boolean[6];
        boolean[] priceCheck2 = new boolean[keys.size()];
        boolean[] differentCheck2 = new boolean[keys3.size()];
        boolean[] capCheck2 = new boolean[capList.size()];
        boolean[] promotCheck2 = new boolean[promotList.size()];
        boolean[] ramCheck2 = new boolean[specRamList.size()];

        if (promotCheck != null) {
            int[] promotId = convert(promotCheck);
            List<Promot> promotCheckList = new PromotDAO().list(promotId);
            promotCheck2 = checkPromot(promotList, promotCheckList);
            sql += " and phone_promot.promotId in (<promotCheck>)";
            map.put("promotCheck", Arrays.asList(promotCheck));
            request.setAttribute("promotCheckList", promotCheckList);
        }

        if (ramCheck != null) {
            sql += " and specId =" + new SpecDAO().get(" and name = 'RAM'", Spec.class, null).get().getId() + " and phone_spec.value in (<ramCheck>)";
            ramCheck2 = checkString2(specRamList, ramCheck);
            map.put("ramCheck", Arrays.asList(ramCheck));
            request.setAttribute("ramCheckList", ramCheck);
        }

        if (starCheck != null) {
            starCheck3 = checkStar(starCheck);
            sql += " and ROUND(phones.avgstar) in (<starCheck>)";
//            Integer[] starCheck3 = new Integer[starCheck.length];
//            for (int i = 0; i < starCheck.length; i++
//            ) {
//                starCheck3[i] = Integer.parseInt(starCheck[i]);
//            }
            map.put("starCheck", Arrays.asList(starCheck));

            request.setAttribute("starCheckList", starCheck);

        }

        if (capCheck != null) {
            int[] capId = convert(capCheck);
            List<Cap> capCheckList = new CapDAO().list(capId);

            capCheck2 = checkCap(capList, capCheckList);
            sql += " and phone_cap.capId in (<capCheck>)";
            map.put("capCheck", Arrays.asList(capCheck));
            request.setAttribute("capCheckList", capCheckList);
        }

        if (brandCheck != null) {
            int[] brandId = convert(brandCheck);
            List<Brand> brandCheckList = new BrandDAO().list(brandId);
            size = brandCheckList.size();
            f = brandCheckList.get(0);
            brandCheck2 = checkBrand(brandList, brandCheckList);
            sql += " and phones.brandId in (<brandCheck>)";
            map.put("brandCheck", Arrays.asList(brandCheck));
            request.setAttribute("brandCheckList", brandCheckList);

        }


        List<Model> modelList = new ArrayList<>();

        if (size == 1) {
            modelList = new AbstractDAO<Model>("models").list(" and brandId = " + f.getId(), Model.class, null, null, null, null);
        }
        boolean[] modelCheck2 = new boolean[modelList.size()];
        if (modelCheck != null) {
            int[] modelId = convert(modelCheck);
            List<Model> modelCheckList = new ModelDAO().list(modelId);
            modelCheck2 = checkModel(modelList, modelCheckList);
            sql += " and phones.modelId in (<modelCheck>)";
            map.put("modelCheck", Arrays.asList(modelCheck));
            request.setAttribute("modelCheckList", modelCheckList);
        }
        if (priceCheck != null) {
            List<Object> os = new ArrayList<>();
            for (String s : keys
            ) {
                for (int i = 0; i < priceCheck.length; i++) {
                    if (priceList.get(s)[0].equals(priceCheck[i])) {
                        os.addAll(new AbstractDAO<Object>("phone_cap").listValue("priceOr", " and priceOr " + s, String.class));
                    }
                }
            }
            sql += " and phone_cap.priceOr in (<priceCheck>)";
            priceCheck2 = checkString(priceList, priceCheck);
            map.put("priceCheck", os);
        }


        if (promotCheck != null) {
            sql += " and phone_promot.promotId in (<promotCheck>)";
            map.put("promotCheck", Arrays.asList(promotCheck));
        }
        if (differentCheck != null) {
            for (String key : keys3
            ) {
                for (int i = 0; i < differentCheck.length; i++) {
                    if (differentList.get(key)[0].equals(differentCheck[i])) {
                        sql += key;
                    }
                }

            }
            differentCheck2 = checkString(differentList, differentCheck);
        }


        String orderby = "";
        if (sort != null) {
            for (String key : keys2
            ) {

                if (sortList.get(key)[0].equals(sort)) {
                    orderby = key;
                    break;
                }
            }
        } else {
            ch = true;
            re = "sort=gia-giam";
            sort = sortList.get(new ArrayList<>(sortList.keySet()).get(0))[0];
            orderby = keys2.get(0);
        }


        List<Phone> phones = new AbstractDAO<Phone>("phones").list0(sql, Phone.class, null, map, Variable.Global.JOIN_PHONE, orderby, 8, paginationnum * 8);
        List<Phone> phones2 = new AbstractDAO<Phone>("phones").list0(sql, Phone.class, null, map, Variable.Global.JOIN_PHONE, orderby, null, null);
        double s = phones2.size();
        double total = 0;
        if (s != 0) total = s / 8;

        if (Math.floor(total) != Math.ceil(total)) total = Math.ceil(total);
        boolean[] finalBrandCheck = priceCheck2;


        if (ch)
            response.sendRedirect("/phone-filter?" + (request.getQueryString() != null ? request.getQueryString() : "") + (!re.equals("") ? "&" + re : "") + (!re2.equals("") ? "&" + re2 : ""));
        else {
            if (search != null && !"".equals(search.trim())) {
                String key = "%" + search + "%";
                sql += " and phones.`name` like '" + key + "' or phones.`desc` like '" +
                        key + "' or brands.`name` like '" +
                        key + "' or models.`name` like '" + key + "' or caps.`cap` like '" + key
                        + "' or colors.name like '" + key + "' or phone_spec.value like '" + key
                        + "' or promots.name like '" + key + "' or endows.`name` like '" + key + "' or sales.name like '" + key + "'";

                if (Statics.keyWords.size() >= 5) {
                    Statics.keyWords.remove();
                }
                Statics.keyWords.add(search);


            }
            new LogDAO().saveLogInfo(request, "Vào trang Filter", PhoneFilterController.class);
            Statics.visits.putIfAbsent("Trang lọc", Statics.visits.getOrDefault("Trang lọc", 0) + 1);
            request.setAttribute("priceCheck0", IntStream.range(0, priceCheck2.length)
                    .mapToObj(idx -> finalBrandCheck[idx]).noneMatch(num -> num.equals(Boolean.TRUE)));
            request.setAttribute("total", total);
            request.setAttribute("sortList", sortList);
            request.setAttribute("capList", capList);
            request.setAttribute("phoneAll", phones2);
            request.setAttribute("paginationnum", paginationnum + 1);
            request.setAttribute("sort", sort);
            request.setAttribute("promotCheck", promotCheck2);
            request.setAttribute("ramCheck", ramCheck2);
            request.setAttribute("differentList", differentList);
            request.setAttribute("differentCheck", differentCheck2);
            request.setAttribute("capCheck", capCheck2);
            request.setAttribute("search", search);
            request.setAttribute("brandList", brandList);
            request.setAttribute("priceList", priceList);
            request.setAttribute("promotList", promotList);
            request.setAttribute("ramList", specRamList);
            request.setAttribute("priceCheck", priceCheck2);
            request.setAttribute("phones", phones);
            request.setAttribute("modelCheck", modelCheck2);
            request.setAttribute("modelList", modelList);
            request.setAttribute("brandCheck", brandCheck2);
            request.setAttribute("starCheck", starCheck3);
            request.getRequestDispatcher("/views/web/productlist.jsp").forward(request, response);
        }

    }

    private boolean[] checkStar(String[] starCheck) {

        boolean[] rs = new boolean[6];
        for (int i = 0; i < rs.length; i++) {

            for (String s : starCheck
            ) {
                if (Integer.parseInt(s) == i) rs[i] = true;
            }
        }
        return rs;


    }

    private boolean[] checkString2(List<PhoneSpec> specRamList, String[] ramCheckList) {

        boolean[] rs = new boolean[specRamList.size()];
        for (int i = 0; i < rs.length; i++) {
            for (String b : ramCheckList
            ) {
                if (specRamList.get(i).getValue().equals(b
                )) rs[i] = true;
            }
        }
        return rs;
    }


    private boolean[] checkSort(List<String> s, String ss) {

        boolean[] rs = new boolean[s.size()];
        for (int i = 0; i < rs.length; i++) {
            if (s.get(i).equals(ss)) rs[i] = true;
        }
        return rs;
    }

    private boolean[] checkPromot(List<Promot> s, List<Promot> ss) {

        boolean[] rs = new boolean[s.size()];
        for (int i = 0; i < rs.length; i++) {
            for (Promot b : ss
            ) {
                if (s.get(i).getId() == b.getId()) rs[i] = true;
            }
        }
        return rs;
    }


    private boolean[] checkCap(List<Cap> s, List<Cap> ss) {
        boolean[] rs = new boolean[s.size()];
        for (int i = 0; i < rs.length; i++) {
            for (Cap b : ss
            ) {
                if (s.get(i).getId() == b.getId()) rs[i] = true;
            }
        }
        return rs;

    }


    private int[] convert(String[] s) {
        int[] rs = new int[s.length];

        for (int i = 0; i < s.length; i++) {
            rs[i] = Integer.parseInt(s[i]);
        }
        return rs;
    }


    private boolean[] checkString(Map<String, String[]> s, String[] ss) {

        List<String> key = new ArrayList<>(s.keySet());

        boolean[] rs = new boolean[key.size()];
        for (int i = 0; i < rs.length; i++) {
            for (int j = 0; j < ss.length; j++) {
                if (s.get(key.get(i))[0].equals(ss[j])) rs[i] = true;
            }
        }
        return rs;
    }


    private boolean[] checkBrand(List<Brand> s, List<Brand> ss) {
        boolean[] rs = new boolean[s.size()];
        for (int i = 0; i < rs.length; i++) {
            for (Brand b : ss
            ) {
                if (s.get(i).getId() == b.getId()) rs[i] = true;
            }
        }
        return rs;
    }

    private boolean[] checkModel(List<Model> s, List<Model> ss) {
        boolean[] rs = new boolean[s.size()];
        for (int i = 0; i < rs.length; i++) {
            for (Model b : ss
            ) {
                if (s.get(i).getId() == b.getId()) rs[i] = true;
            }
        }
        return rs;
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws
            ServletException, IOException {
        doGet(request, response);
    }


}
