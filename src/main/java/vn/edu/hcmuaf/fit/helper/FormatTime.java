package vn.edu.hcmuaf.fit.helper;

import org.ocpsoft.pretty.time.PrettyTime;

import java.sql.Timestamp;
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

    public static String format(String s) {
        if (s == null) {
            return "N/A";
        }
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
        return Instant.ofEpochSecond(Long.parseLong(s)).atZone(ZoneId.systemDefault()).format(formatter);

    }

}
