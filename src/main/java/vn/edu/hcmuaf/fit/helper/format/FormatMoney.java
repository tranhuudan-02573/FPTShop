package vn.edu.hcmuaf.fit.helper.format;

import java.text.NumberFormat;
import java.util.Locale;

public class FormatMoney {

    public static String format(Integer money) {
        String rs = "";
        if (money != null) {
            NumberFormat formatter = NumberFormat.getCurrencyInstance(new Locale("vi", "VN")); // tạo đối tượng NumberFormat với địa phương là tiếng Việt và Việt Nam
            rs = formatter.format(money);
        }
        return rs;
    }

}
