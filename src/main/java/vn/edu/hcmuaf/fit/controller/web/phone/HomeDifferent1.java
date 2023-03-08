package vn.edu.hcmuaf.fit.controller.web.phone;

import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.dao.impl.StateDAO;
import vn.edu.hcmuaf.fit.model.common.State;
import vn.edu.hcmuaf.fit.model.phone.Phone;
import vn.edu.hcmuaf.fit.model.phone.PhoneSpec;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "HomeDifferent1", value = "/home-different1")
public class HomeDifferent1 extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String sql = " and phones.saleId is not null and phone_stateId <>" + new StateDAO().get(" and name='DA XOA'", State.class, null).get().getId();
        String page = request.getParameter("page");
        int pagen = 1;

        if (page != null) {
            pagen = Integer.parseInt(page);
        }

        List<Phone> phones = new AbstractDAO<Phone>("phones").list0(sql, Phone.class, null, null, Variable.Global.JOIN_PHONE, null, 5, 5 * (pagen - 1));
        String s = "";
        for (Phone phone : phones
        ) {


            s += "  <div class=\"p-2\" style=\"box-shadow: unset; width: 20%;\">\n" +
                    "                                    <div class=\"card border rounded-2 \">\n" +
                    "                                        <div class=\"card-body \" style=\"padding: 0.75rem;\">\n" +
                    "                                            <div class=\" d-block overflow-hidden   \">\n" +
                    "                                                <style>\n" +
                    "                                                    p {\n" +
                    "                                                        margin: 0;\n" +
                    "\n" +
                    "                                                    }\n" +
                    "\n" +
                    "                                                    .quote::before {\n" +
                    "                                                        content: '●';\n" +
                    "                                                        margin-right: 2px;\n" +
                    "                                                        left: 0;\n" +
                    "                                                        top: 0;\n" +
                    "                                                        color: #333;\n" +
                    "                                                        font-size: 10px;\n" +
                    "                                                    }\n" +
                    "\n" +
                    "                                                </style>\n" +
                    "                                                <div class=\"d-flex flex-column align-items-strech w-100  \">\n" +
                    "\n" +
                    "                                                    <div class=\" align-self-start\" style=\"height:18px\">\n";
            if (phone.getInstallment()) s +=
                    "                                                        <span class=\"badge badge-danger mr-1\">trả góp 0%</span>\n";
            s +=
                    "\n" +
                            "                                                    </div>\n" +
                            "\n" +
                            "                                                    <a href=\"${pageContext.request.contextPath}/phone-detail?id=" + phone.getId() + "&page=1&page2=1\"\n" +
                            "                                                       class=\"text-dark align-self-stretch\" style=\"height: 375px;\">\n" +
                            "                                                        <div class=\" cart-content  h-100\">\n" +
                            "                                                            <div class=\"my-2 d-block overflow-hidden item hvr-float \">\n" +
                            "                                                                <img class=\"object-cover mw-100 \"\n" +
                            "                                                                     src=\"" + phone.getThumbnail() + "\" alt=\"\">\n" +
                            "                                                            </div>\n" +
                            "                                                            <h3 class=\" product-title overflow-hidden   mb-1 \" style=\"display: -webkit-box;\n" +
                            "-webkit-box-orient: vertical;\n" +
                            "-webkit-line-clamp: 2;font-size: 14px;\">\n" +
                            "                                                                " + phone.getName() + "\n" +
                            "                                                            </h3>\n" +
                            "\n" +
                            "                                                            <div class=\"mb-1\">\n";

            List<PhoneSpec> specs = phone._specs();
            for (PhoneSpec spec : specs) {
                if ("LR".equalsIgnoreCase(spec._spec().getKey()) || "TDR".equalsIgnoreCase(spec._spec().getKey())) {
                    s += "<span class=\"mr-2 badge badge-light mb-1\">\n" +
                            "                                                                                    " + spec.getValue() + "\n" +
                            "                                                                            </span>\n";

                }
            }

            s +=
                    "\n" +
                            "\n" +
                            "                                                            </div>\n" +
                            "\n" +
                            "                                                            <div class=\"mb-1\">\n" +
                            "                                                                <i class=\" d-inline-block text-decoration-line-through price-old\"\n" +
                            "                                                                   style=\"text-decoration: line-through\">\n" +
                            "                                                                    40.000.000đ</i>\n" +
                            "                                                                <span class=\"badge badge-default peach-gradient\">-25%</span>\n" +
                            "                                                                <b class=\"d-inline-block price-new \"></b>\n" +
                            "                                                            </div>\n" +
                            "                                                            <strong class=\"fw-bold d-block mb-1 text-danger\">38.990.000đ</strong>\n" +
                            "\n" +
                            "                                                            <div class=\" mb-1 d-flex flex-end\">\n" +
                            "\n" +
                            "                                                                <p class=\"ms-1 fw-light d-inline-block align-middle \"\n" +
                            "                                                                   style=\"font-size: 12px;\">\n" +
                            "                                                                </p>\n" +
                            "                                                            </div>\n" +
                            "\n" +
                            "                                                        </div>\n" +
                            "                                                    </a>\n" +
                            "                                                    <div class=\"mt-2  d-flex justify-content-between \">\n" +
                            "                                                        <a val3=\"\" val=\"" + phone.getId() + "\" val2=\"" + phone._colors().get(0).getColorId() + "\" class=\" add-cart d-block  align-middle\"\n" +
                            "                                                           style=\"font-size:14px ;\">\n" +
                            "                                                            <i class=\"fa-regular fa-square-plus fa-sm\"></i> gio hang\n" +
                            "                                                        </a>\n" +
                            "                                                        <a  val3=\"\" val=\"" + phone.getId() + "\" val2=\"" + phone._colors().get(0).getColorId() + "\" class=\" add-wish d-block  align-middle\"\n" +
                            "                                                            style=\"font-size:14px ;\">\n" +
                            "                                                            <i class=\"fa-regular fa-heart fa-sm\"></i> yêu thích\n" +
                            "                                                        </a>\n" +
                            "                                                    </div>\n" +
                            "                                                </div>\n" +
                            "                                            </div>\n" +
                            "                                        </div>\n" +
                            "                                    </div>\n" +
                            "                                </div> ";

        }


        response.setContentType("text/html");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write(s);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}
