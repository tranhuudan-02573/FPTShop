package vn.edu.hcmuaf.fit.controller.api.users;

import org.mindrot.jbcrypt.BCrypt;
import vn.edu.hcmuaf.fit.dao.AbstractDAO;

import java.sql.Timestamp;

public class UserDAO extends AbstractDAO<User> {
    public UserDAO() {
        super("users");
    }

    public boolean checkPass(User user, String pass) {
        return BCrypt.checkpw(pass, user.getPassword());
    }

    public void updateDelete(User user) {
        if (new UserDAO().get(" and id=" + user.getId(), User.class, null).get().getIsDelete()) {
            user.setRestored_at(new Timestamp(System.currentTimeMillis()));
            update("update users set restored_by=:t.restored_by,restored_at=:t.restored_at,isDelete=false   where id=:t.id", user);

        }
    }

    public boolean updatePass(User user, String pass) {
        return update(" update users set password ='" + pass + "' where id=:t.id", user);
    }

    public void deleteSoftUser(User phone) {
        Boolean b = new UserDAO().get(" and id=" + phone.getId(), User.class, null).get().getIsDelete();
        if (b == null || !b) {
//            phone.setDeleted_at(new Timestamp(System.currentTimeMillis()));
            update("update users set  isDelete=true,deleted_at =:t.deleted_at,deleted_by=:t.deleted_by where id = :t.id ", phone);
        }
    }


    public boolean update(User u) {
        u.setUpdated_at(new Timestamp(System.currentTimeMillis()));
<<<<<<< Updated upstream
        return update(" update users set phone=:t.phone,name=:t.name,address=:t.address,gender=:t.gender,email=:t.email,updated_at=:t.updated_at,birthD = :t.birthD,DistrictID = :t.districtID,ProvinceID = :t.provinceID,WardCode = :t.wardCode where id=:t.id", u);
=======
        return update(" update users set enable=:t.enable ,phone=:t.phone,name=:t.name,address=:t.address,active=:t.active,gender=:t.gender,email=:t.email,updated_at=:t.updated_at where id=" + u.getId(), u);
    }

    public boolean updateName(User u) {
        u.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        return update(" update users set name=:t.name,gender = :t.gender,updated_at=:t.updated_at where id=" + u.getId(), u);
>>>>>>> Stashed changes
    }


    public void active(Integer id) {
        update(" update users set active =true where id=" + id + "", null);
    }

    public int save(User u) {
        u.setCreated_at(new Timestamp(System.currentTimeMillis()));
        u.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        u.setPassword(BCrypt.hashpw(u.getPassword(), BCrypt.gensalt(10)));
        return insertWithId(" insert into users(enable,phone,password,`name`,address,gender,email,created_at,updated_at,active,permission,isDelete,method_pass)" +
                " values(1,:t.phone,:t.password,:t.name,:t.address,:t.gender,:t.email,:t.created_at,:t.updated_at,0,'USER',0,:t.method_pass)  ", u);
    }

    public int save2(User u) {
        u.setCreated_at(new Timestamp(System.currentTimeMillis()));
        u.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        return insertWithId(" insert into users(avatar,enable,`name`,gender,email,created_at,updated_at,active,permission,method_pass,isDelete)" +
                " values(:t.avatar,enable,:t.name,:t.gender,:t.email,:t.created_at,:t.updated_at,:t.active,:t.permission,:t.method_pass,:t.isDelete)  ", u);
    }


    public User findAccount(String email, String pass) {
        return get(" and email='" + email + "' and password='" + pass + "'", User.class, null).get();
    }

    public boolean hasEmail(String email) {
        return get(" and email='" + email + "'", User.class, null).orElse(null) != null;
    }

    public boolean hasPhone(String phone) {
        return get(" and phone='" + phone + "'", User.class, null).orElse(null) != null;
    }

    public boolean hasEmail2(String email, Integer id) {
        return get(" and email='" + email + "' and id <> " + id, User.class, null).orElse(null) != null;
    }

    public boolean hasPhone2(String phone, Integer id) {
        return get(" and phone='" + phone + "' and id <> " + id, User.class, null).orElse(null) != null;
    }

    public void delete(User s) {
        update(" delete from users where id=:t.id", s);
    }

    public Integer getID(String cusEmail) {
        try {
            return Integer.parseInt(getCustom("id", "and email='" + cusEmail + "'"));
        } catch (Exception e) {
            return null;
        }
    }

    public void updateAvatar(User user) {
        user.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        update(" update users set avatar=:t.avatar,created_at=:t.created_at,updated_at=:t.updated_at where id=:t.id", user);
    }

    public void updateGG(User user) {
        user.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        update(" update users set phone =:t.phone,address=:t.address ,updated_at=:t.updated_at where id=:t.id", user);
    }
}

