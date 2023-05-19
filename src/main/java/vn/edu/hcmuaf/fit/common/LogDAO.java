package vn.edu.hcmuaf.fit.common;

import org.jdbi.v3.core.statement.Update;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;
import vn.edu.hcmuaf.fit.db.JDBiConnector;
import vn.edu.hcmuaf.fit.model.common.Log;
import vn.edu.hcmuaf.fit.controller.api.users.User;
import vn.edu.hcmuaf.fit.until.RequestUtil;
import vn.edu.hcmuaf.fit.until.SessionUntil;

import javax.servlet.http.HttpServletRequest;
import java.sql.Timestamp;

public class LogDAO<T> {

    AbstractDAO<T> dao;

    public LogDAO(AbstractDAO<T> dao) {
        this.dao = dao;
    }

    public void insert(String sql, Log log) {
        int i = JDBiConnector.get().withHandle(handle -> {
            Update u = handle.createUpdate(sql);
            if (log != null)
                u.bindBean("t", log);
            return u.execute();
        });
    }

    public void save(Log log) {
        log.setCreated_at(new Timestamp(System.currentTimeMillis()));

        insert(" insert into logs(`level`,userId,url,created_at,content,src,ip,`table`,`method`) values(:t.level,:t.userId,:t.url,:t.created_at,:t.content,:t.src,:t.ip,:t.table,:t.method)", log);

    }

    public void saveLog(String level) {
        Log log = new Log();
        HttpServletRequest request = RequestUtil.getRequest();
        String ip = request.getHeader("X-FORWARDED-FOR");
        User user = (User) SessionUntil.get(request, "USER");
        log.setUserId(user == null ? null : user.getId());
        if (ip == null || ip.isEmpty()) {
            ip = request.getRemoteAddr();
        }
        log.setLevel(level);
        log.setIp(ip);
        log.setUrl(request.getRequestURL().toString() + "?" + request.getQueryString());
        log.setTable(dao.getTable());
        log.setMethod(request.getMethod());

        save(log);
    }

    public void saveLogInfo() {

        saveLog("INFO");
    }

    public void saveLogWarning(AbstractDAO<T> a) {
        saveLog("WARNING");
    }

    public void saveLogDANGER(AbstractDAO<T> a) {
        saveLog("DANGER");
    }


    public void saveLogALERT(AbstractDAO<T> a) {

        saveLog("ALERT");
    }


}
