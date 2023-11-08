package vn.edu.hcmuaf.fit.until;

import vn.edu.hcmuaf.fit.api.brands.Brand;
import vn.edu.hcmuaf.fit.api.brands.BrandDAO;
import vn.edu.hcmuaf.fit.api.models.Model;
import vn.edu.hcmuaf.fit.api.models.ModelDAO;

import java.util.List;

public class BreadCrumbUntil {

    public static String process(String[] ss, String[] ss2) {
        StringBuilder sb = new StringBuilder();
        if (ss != null) {


            int[] ids = new int[ss.length];

            for (int i = 0; i < ss.length; i++) {
                ids[i] = Integer.parseInt(ss[i]);
            }
            List<Brand> b = new BrandDAO().list(ids);
            int[] count = {0};
            b.forEach(s -> {
                sb.append(s.getName());
                count[0]++;
                if (count[0] != b.size()) {
                    sb.append(", ");
                }
            });


        }

        if (ss != null && ss2 != null)
            sb.append(" - ");

        if (ss2 != null) {
            int[] ids2 = new int[ss2.length];

            for (int i = 0; i < ss2.length; i++) {
                ids2[i] = Integer.parseInt(ss2[i]);
            }
            int[] count = {0};
            List<Model> m = new ModelDAO().list(ids2);
            m.forEach(s -> {
                sb.append(s.getName());
                count[0]++;
                if (count[0] != m.size()) {
                    sb.append(", ");
                }
            });
        }
        return sb.toString();
    }

}
