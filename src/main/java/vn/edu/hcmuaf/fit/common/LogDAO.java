package vn.edu.hcmuaf.fit.common;

import vn.edu.hcmuaf.fit.controller.api.nhapxuat.chitietnhap.ImportInvoiceDetail;
import vn.edu.hcmuaf.fit.controller.api.nhapxuat.chitietnhap.ImportInvoiceDetailDAO;
import vn.edu.hcmuaf.fit.controller.api.phoneCap.PhoneCap;
import vn.edu.hcmuaf.fit.controller.api.phoneCap.PhoneCapDAO;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.model.common.Log;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.http.HttpServletRequest;
import java.sql.Timestamp;
import java.util.List;

public class LogDAO extends AbstractDAO<Log> {


    public LogDAO() {
        super("logs");
    }

    public void save(Log log) {
        log.setCreated_at(new Timestamp(System.currentTimeMillis()));

        insert(" insert into logs(`level`,userId,url,created_at,content,src,ip,`method`) values(:t.level,:t.userId,:t.url,:t.created_at,:t.content,:t.src,:t.ip,:t.method)", log);

    }

    public void saveLog(HttpServletRequest request, Log log, String level, String content) {
        User user = (User) SessionUntil.get(request, "USER");
        log.setUserId(user == null ? null : user.getId());
        log.setLevel(level);
        log.setContent(content);
        log.setIp(request.getRemoteAddr());
        log.setUrl(request.getRequestURL().toString() + "?" + request.getQueryString());
        log.setMethod(request.getMethod());
        save(log);
    }

    public void saveLogInfo(HttpServletRequest request, String content, Class cl) {
        Log log = new Log();
        log.setSrc(cl.getName());
        saveLog(request, log, "INFO", content);
    }

    public void saveLogWarning(HttpServletRequest request, String content, Class cl) {
        Log log = new Log();
        log.setSrc(cl.getName());
        saveLog(request, log, "WARNING", content);
    }

    public void saveLogDANGER(HttpServletRequest request, String content, Class cl) {
        Log log = new Log();
        log.setSrc(cl.getName());
        saveLog(request, log, "DANGER", content);
    }


    public void saveLogALERT(HttpServletRequest request, String content, Class cl) {
        Log log = new Log();
        log.setSrc(cl.getName());
        saveLog(request, log, "ALERT", content);
    }

    public void saveLogAdmin(HttpServletRequest request, Log log, String level, String content) {
        User user = (User) SessionUntil.get(request, "ADMIN");
        log.setUserId(user == null ? null : user.getId());
        log.setLevel(level);
        log.setContent(content);
        log.setIp(request.getRemoteAddr());
        log.setUrl(request.getRequestURL().toString() + "?" + request.getQueryString());
        log.setMethod(request.getMethod());
        save(log);
    }

    public void saveLogInfoAdmin(HttpServletRequest request, String content, Class cl) {
        Log log = new Log();
        log.setSrc(cl.getName());
        saveLogAdmin(request, log, "INFO", content);
    }

    public void saveLogWarningAdmin(HttpServletRequest request, String content, Class cl) {
        Log log = new Log();
        log.setSrc(cl.getName());
        saveLogAdmin(request, log, "WARNING", content);
    }

    public void saveLogDANGERAdmin(HttpServletRequest request, String content, Class cl) {
        Log log = new Log();
        log.setSrc(cl.getName());
        saveLogAdmin(request, log, "DANGER", content);
    }


    public void saveLogALERTAdmin(HttpServletRequest request, String content, Class cl) {
        Log log = new Log();
        log.setSrc(cl.getName());
        saveLogAdmin(request, log, "ALERT", content);
    }

    public void deleteLog(int id) {
        delete("DELETE FROM confirmationtoken  WHERE id=" + id, null);
    }

    public void deleteLog1(int id) {
        delete("DELETE FROM confirmationtoken  WHERE id=" + id + "  and level = 'ALERT' and src = 'vn.edu.hcmuaf.fit.controller.web.user.Login' and method='POST' and url='http://localhost:8088/login?null' and content like 'Tài khoản ngoài hệ thống%'", null);
    }

    public void deleteLog2(int id) {
        delete("DELETE FROM confirmationtoken  WHERE id=" + id + "  and level = 'ALERT' and src = 'vn.edu.hcmuaf.fit.controller.web.user.Login' and method='POST' and url='http://localhost:8088/login?null' and content like 'Đăng nhập thất bại%'", null);
    }

    public void deleteAll() {
        delete("DELETE FROM confirmationtoken", null);
    }

    public void deleteAll1() {
        delete("DELETE FROM confirmationtoken where   level = 'ALERT' and src = 'vn.edu.hcmuaf.fit.controller.web.user.Login' and method='POST' and url='http://localhost:8088/login?null' and content like 'Tài khoản ngoài hệ thống%' ", null);
    }

    public void deleteAll2() {
        delete("delete from logs where   level = 'ALERT' and src = 'vn.edu.hcmuaf.fit.controller.web.user.Login' and method='POST' and url='http://localhost:8088/login?null' and content like 'Đăng nhập thất bại%'", null);
    }

    public static void main(String[] args) {

        List<PhoneCap> pp = new PhoneCapDAO().list("", PhoneCap.class, null, null, null, null);


        for (int i = 0; i < pp.size(); i++) {
            ImportInvoiceDetail ip = new ImportInvoiceDetail();
            ip.setImport_invoiceId(6);
            ip.setPhoneId(pp.get(i).getPhoneId());
            ip.setCapId(pp.get(i).getCapId());
            ip.setPrice(5000000);
            ip.setTotal(50);
            new ImportInvoiceDetailDAO().save(ip);
            System.out.println("dan");
        }


    }

}
