package vn.edu.hcmuaf.fit.helper;

import org.ocpsoft.pretty.time.PrettyTime;

import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Date;

public class FormatTime {


    public static String format(Timestamp lt, boolean time) {
<<<<<<< Updated upstream
        if (lt == null) {
            return "N/A";
        }
=======
>>>>>>> Stashed changes
        if (time) {
            PrettyTime prettyTime = new PrettyTime();
            return prettyTime.format(new Date(lt.getTime()));

        } else {
            LocalDateTime now = lt.toLocalDateTime();

            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
            return now.format(formatter);
        }
    }

<<<<<<< Updated upstream
=======
    public static void main(String[] args) {
        System.out.println(format(new Timestamp(System.currentTimeMillis()), false));
    }

>>>>>>> Stashed changes
}
