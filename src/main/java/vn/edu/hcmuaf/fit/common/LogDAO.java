package vn.edu.hcmuaf.fit.common;

import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.model.common.Log;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.http.HttpServletRequest;
import java.sql.Timestamp;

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

        delete("delete from logs where id = " + id, null);

    }

    public void deleteAll() {
        delete("delete from logs", null);
    }
}
