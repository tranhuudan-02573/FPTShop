package vn.edu.hcmuaf.fit.api.sales;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.joda.time.DateTime;
import org.joda.time.Duration;
import org.joda.time.Period;
import vn.edu.hcmuaf.fit.api.phones.Phone;
import vn.edu.hcmuaf.fit.api.phones.PhoneDAO;
import vn.edu.hcmuaf.fit.commnon.Base;

import java.io.Serializable;
import java.sql.Timestamp;
import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Sale extends Base<Sale> implements Serializable {
    private String name;
    private String desc;
    private String img;
    private Integer value;
    private Timestamp end_at;
    private Timestamp start_at;

    public List<Phone> _phones() {

        return PhoneDAO.getInstance()
                .list(" and  enable is true  and saleId = " + this.id, Phone.class, null, null, null, null);
    }


    public Period getPeriod() {

        if (new Timestamp(System.currentTimeMillis()).after(start_at) && new Timestamp(System.currentTimeMillis()).before(end_at)) {
            Duration duration = new Duration(new DateTime(), new DateTime(end_at.getTime()));
            return duration.toPeriod().normalizedStandard();
        } else if (new Timestamp(System.currentTimeMillis()).before(start_at)) {
            Duration duration = new Duration(new DateTime(), new DateTime(start_at.getTime()));
            return duration.toPeriod().normalizedStandard();
        } else if (new Timestamp(System.currentTimeMillis()).after(end_at)) {
            Duration duration = new Duration(new DateTime(end_at.getTime()), new DateTime());
            return duration.toPeriod().normalizedStandard();
        } else return null;

    }

    public Period getPeriod2() {
        Duration duration = new Duration(new DateTime(), new DateTime(start_at.getTime()));
        Period period = duration.toPeriod().normalizedStandard();
        int daysDiff = period.getDays();
        int hoursDiff = period.getHours();
        int minutesDiff = period.getMinutes();
        int secondsDiff = period.getSeconds();
        return period;
    }


}
