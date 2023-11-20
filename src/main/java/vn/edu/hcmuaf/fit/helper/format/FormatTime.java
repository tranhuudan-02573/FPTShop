package vn.edu.hcmuaf.fit.helper.format;

import org.ocpsoft.pretty.time.PrettyTime;

import java.sql.Timestamp;
import java.text.SimpleDateFormat;
import java.time.Instant;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.util.Date;

public class FormatTime {


    public static String format(Timestamp lt, boolean time) {
        if (lt == null) {
            return "N/A";
        }
        if (time) {
            PrettyTime prettyTime = new PrettyTime();
            return prettyTime.format(new Date(lt.getTime()));

        } else {
            LocalDateTime now = lt.toLocalDateTime();

            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd");
            return now.format(formatter);

        }
    }

    public static Timestamp convertStringToTimestamp(String str_date) {
        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyyMMddHHmmss");
        try {
            java.util.Date parsedDate = dateFormat.parse(str_date);
            return new Timestamp(parsedDate.getTime());
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    public static String format(String s) {
        if (s == null) {
            return "N/A";
        }
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
        return Instant.ofEpochSecond(Long.parseLong(s)).atZone(ZoneId.systemDefault()).format(formatter);

    }

}
