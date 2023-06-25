package vn.edu.hcmuaf.fit.dao;

import org.jdbi.v3.core.statement.Query;
import org.jdbi.v3.core.statement.Update;
import vn.edu.hcmuaf.fit.constant.Variable;
import vn.edu.hcmuaf.fit.db.JDBiConnector;

import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Optional;


public class AbstractDAO<T> {
    protected String table;


    public String getTable() {
        return this.table;
    }

    protected final String SELECT_ALL_PHONE = "select distinct phones.* " +
            "from phones  \n" +
            "LEFT JOIN types  on phones.typeId = types.id\n" +
            "LEFT JOIN sales \ton phones.saleId = sales.id\n" +

            "LEFT JOIN models  on phones.modelId = models.id\n" +
            "LEFT JOIN brands on phones.brandId = brands.id\n" +
            "LEFT JOIN phone_promot  on phones.id = phone_promot.phoneId\n" +
            "LEFT JOIN phone_color  on phones.id = phone_color.phoneId\n" +
            "LEFT JOIN images  on phones.id = images.phoneId \n" +
            "left join phone_spec  on phones.id = phone_spec.phoneId\n" +
            " where true ";


    public AbstractDAO(String table) {
        this.table = table;
    }


    //
//
    // trả ra danh sách select 1 field trong bảng là String value và sql là câu query
    public List<?> listValue(String value, String sql, Class<?> t) {
        return JDBiConnector.get().withHandle(handle -> {
            return handle.createQuery("select distinct " + value + " from " + this.table + " where 1=1 " + sql).define("TABLE", this.table).mapTo(t).list();
        });
    }


    public List<T> list(String sql, Class<T> t, T t2, Integer num, Map<String, List<Object>> map, Variable.Global gl) {

        String j = "";
        if (gl != null) {
            if (gl.equals(Variable.Global.JOIN_PHONE)) {
                j = " LEFT JOIN types  on phones.typeId = types.id LEFT JOIN sales on phones.saleId = sales.id  LEFT JOIN models  on phones.modelId = models.id LEFT JOIN brands on phones.brandId = brands.id LEFT JOIN phone_promot  on phones.id = phone_promot.phoneId LEFT JOIN phone_color  on phones.id = phone_color.phoneId LEFT JOIN images  on phones.id = images.phoneId left join phone_spec  on phones.id = phone_spec.phoneId ";
            }
            if (gl.equals(Variable.Global.JOIN_ORDER)) {
            }
            if (gl.equals(Variable.Global.JOIN_USER)) {
                j = " LEFT JOIN users on users.id = history_login.userId ";
            }
            if (gl.equals(Variable.Global.PERMISSION_ACTION)) {
                j = " LEFT JOIN permission_action on permission_action.actionId = actions.id ";
            }
            if (gl.equals(Variable.Global.USER_PERMISSION)) {
                j = " LEFT JOIN permission_action on users.id = permission_action.userId ";
            }
            if (gl.equals(Variable.Global.SPEC_TYPE)) {
                j = " LEFT JOIN spec_type on spec_type.id = specs.spec_typeId ";
            }
            if (gl.equals(Variable.Global.AGENCY)) {
                j = " LEFT JOIN phone_cap on phone_cap.agencyId = agencys.id ";
            }
            if (gl.equals(Variable.Global.PHONE_CAP)) {
                j = " LEFT JOIN phones on phone_cap.phoneId = phones.id LEFT JOIN caps on caps.id = phone_cap.capId ";
            }
        }


        String q = "select distinct " + this.table + ".* from <TABLE>" + j + " where true " + sql;

        if (num != null) q += " limit " + num;
        String finalQ = q;
        return JDBiConnector.get().withHandle(handle -> {
            Query query = handle.createQuery(finalQ).define("TABLE", this.table);
            if (map != null && !map.isEmpty()) {
                List<String> keys = new ArrayList<>(map.keySet());
                for (String key : keys
                ) {
                    query.bindList(key, map.get(key));
                }
            }
            if (t2 != null) query.bindBean("t", t2);

            return query.mapToBean(t).list();
        });
    }


    public List<T> list2(String sql, Class<T> t, T t2, Integer num, Map<String, List<Object>> map, Variable.Global gl) {

        String j = "";
        if (gl != null) {
            if (gl.equals(Variable.Global.JOIN_PHONE)) {
                j = " LEFT JOIN types  on phones.typeId = types.id LEFT JOIN sales on phones.saleId = sales.id  LEFT JOIN models  on phones.modelId = models.id LEFT JOIN brands on phones.brandId = brands.id LEFT JOIN phone_promot  on phones.id = phone_promot.phoneId LEFT JOIN phone_color  on phones.id = phone_color.phoneId LEFT JOIN images  on phones.id = images.phoneId left join phone_spec  on phones.id = phone_spec.phoneId ";
            }
            if (gl.equals(Variable.Global.JOIN_ORDER)) {
            }
            if (gl.equals(Variable.Global.JOIN_USER)) {
                j = " LEFT JOIN users on users.id = history_login.userId ";
            }
            if (gl.equals(Variable.Global.PERMISSION_ACTION)) {
                j = " LEFT JOIN permission_action on permission_action.actionId = actions.id ";
            }
            if (gl.equals(Variable.Global.USER_PERMISSION)) {
                j = " LEFT JOIN permission_action on users.id = permission_action.userId ";
            }
            if (gl.equals(Variable.Global.SPEC_TYPE)) {
                j = " LEFT JOIN spec_type on spec_type.id = specs.spec_typeId ";
            }
            if (gl.equals(Variable.Global.AGENCY)) {
                j = " LEFT JOIN phone_cap on phone_cap.agencyId = agencys.id ";
            }
            if (gl.equals(Variable.Global.PHONE_CAP)) {
                j = " LEFT JOIN phones on phone_cap.phoneId = phones.id LEFT JOIN caps on caps.id = phone_cap.capId ";
            }
        }


        String q = "select distinct " + this.table + ".value from <TABLE>" + j + " where true " + sql;

        if (num != null) q += " limit " + num;
        String finalQ = q;
        return JDBiConnector.get().withHandle(handle -> {
            Query query = handle.createQuery(finalQ).define("TABLE", this.table);
            if (map != null && !map.isEmpty()) {
                List<String> keys = new ArrayList<>(map.keySet());
                for (String key : keys
                ) {
                    query.bindList(key, map.get(key));
                }
            }
            if (t2 != null) query.bindBean("t", t2);

            return query.mapToBean(t).list();
        });
    }

    public List<T> list0(String sql, Class<T> t, T t2, Map<String, List<Object>> map, Variable.Global gl, String orderby, Integer limit, Integer offset) {
        String j = "";
        if (gl != null) {
            if (gl.equals(Variable.Global.JOIN_PHONE)) {
                j = " LEFT JOIN phone_cap on phones.id = phone_cap.phoneId    LEFT JOIN sales on phones.saleId = sales.id  LEFT JOIN models  on phones.modelId = models.id LEFT JOIN brands on phones.brandId = brands.id LEFT JOIN phone_promot  on phones.id = phone_promot.phoneId LEFT JOIN phone_color  on phones.id = phone_color.phoneId LEFT JOIN images  on phones.id = images.phoneId left join phone_spec  on phones.id = phone_spec.phoneId  left join caps on phone_cap.capId = caps.id   left join colors on phone_color.colorId = colors.id left join promots on phone_promot.promotId = promots.id left join phone_endow on phones.id = phone_endow.phoneId left join endows on phone_endow.endowId = endows.id ";
            }
            if (gl.equals(Variable.Global.JOIN_ORDER)) {
            }
            if (gl.equals(Variable.Global.JOIN_USER)) {
            }
            if (gl.equals(Variable.Global.JOIN_PHONE_REVIEW)) {
                j = "cross join phone_review on reviews.id  = phone_review.commentId";
            }
        }


        String q = "select distinct " + this.table + ".* from <TABLE>" + j + " where true " + sql;


        if (orderby != null) q += " order by " + orderby;
        if (limit != null && offset != null) {
            q += " limit " + limit + " offset " + offset;
        }
        String finalQ = q;
        return JDBiConnector.get().withHandle(handle -> {
            Query query = handle.createQuery(finalQ).define("TABLE", this.table);
            if (map != null && !map.isEmpty()) {
                List<String> keys = new ArrayList<>(map.keySet());
                for (String key : keys
                ) {
                    query.bindList(key, map.get(key));
                }
            }
            if (t2 != null) query.bindBean("t", t2);

            return query.mapToBean(t).list();
        });
    }

    public List<T> list1(String select, String sql, Class<T> t, T t2, Map<String, List<Object>> map, Variable.Global gl, String orderby, Integer limit, Integer offset) {
        String j = "";
        if (gl != null) {
            if (gl.equals(Variable.Global.JOIN_PHONE)) {
                j = " LEFT JOIN types  on phones.typeId = types.id LEFT JOIN sales on phones.saleId = sales.id  LEFT JOIN models  on phones.modelId = models.id LEFT JOIN brands on phones.brandId = brands.id LEFT JOIN phone_promot  on phones.id = phone_promot.phoneId LEFT JOIN phone_color  on phones.id = phone_color.phoneId LEFT JOIN images  on phones.id = images.phoneId left join phone_spec  on phones.id = phone_spec.phoneId ";
            }
            if (gl.equals(Variable.Global.JOIN_ORDER)) {
            }
            if (gl.equals(Variable.Global.JOIN_USER)) {
            }
            if (gl.equals(Variable.Global.JOIN_PHONE_REVIEW)) {
                j = " cross join phone_review on reviews.id  = phone_review.commentId ";
            }
        }


        String q = "select distinct " + select + this.table + ".* from <TABLE>" + j + " where true " + sql;


        if (orderby != null) q += " order by " + orderby;
        if (limit != null && offset != null) {
            q += " limit " + limit + " offset " + offset;
        }
        String finalQ = q;
        return JDBiConnector.get().withHandle(handle -> {
            Query query = handle.createQuery(finalQ).define("TABLE", this.table);
            if (map != null && !map.isEmpty()) {
                List<String> keys = new ArrayList<>(map.keySet());
                for (String key : keys
                ) {
                    query.bindList(key, map.get(key));
                }
            }
            if (t2 != null) query.bindBean("t", t2);

            return query.mapToBean(t).list();
        });
    }

    // trả ra 1 giá trị duy nhất select 1 field trong bảng là String value và sql là câu query
    // ví dụ phone của ng dùng email của ng dùng là duy nhất
    public String getCustom(String custom, String sql) {
        String q = "select " + custom + " from <TABLE> " + "where 0=0 " + sql;
        return JDBiConnector.get().withHandle(handle -> {
            return handle.createQuery(q).define("TABLE", this.table).mapTo(String.class).one();
        });
    }

    public String getCustom2(String custom, String sql, String join) {
        String q = "select " + custom + " from <TABLE> " + join + "where 0=0 " + sql;
        return JDBiConnector.get().withHandle(handle -> {
            return handle.createQuery(q).define("TABLE", this.table).mapTo(String.class).one();
        });
    }

    public List<String> listCustom(String custom, String sql) {
        String q = "select " + custom + " from <TABLE> " + "where 0=0 " + sql;
        return JDBiConnector.get().withHandle(handle -> {
            return handle.createQuery(q).define("TABLE", this.table).mapTo(String.class).list();
        });
    }

    public List<String> listCustom2(String custom, String sql, String join) {
        String q = "select " + custom + " from <TABLE> " + join + "where 0=0 " + sql;
        return JDBiConnector.get().withHandle(handle -> {
            return handle.createQuery(q).define("TABLE", this.table).mapTo(String.class).list();
        });
    }


    // đếm số dòng dữ liệu của 1 câu query trong bảng đó thay vì trả ra list và .size
    public int count(String count, String sql) {

        String q = "select count(" + count + ")" + " from <TABLE>" + " where 0=0 " + sql;
        return (int) JDBiConnector.get().withHandle(handle -> {
            return handle.createQuery(q).define("TABLE", this.table).mapTo(int.class).one();
        });
    }

    // trả ra giá trị lớn nhất của 1 field là String max theo câu query ví dụ mấy max ngày max tuổi
    public int max(String max, String sql) {
        String q = "select max(" + max + ")" + " from <TABLE>" + " where 0=0 " + sql;
        return (int) JDBiConnector.get().withHandle(handle -> {
            return handle.createQuery(q).define("TABLE", this.table).mapTo(int.class).one();
        });
    }

    // lấy hết các trường ko trùng lặp nhau của câu query trả ra 1 dòng ví dụ lấy theo id
    public Optional<T> get(String sql, Class<T> t, T t2) {
        String q = "select distinct " + this.table + ".* from <TABLE> where 0=0 " + sql;
        return JDBiConnector.get().withHandle(handle -> {
            Query query = handle.createQuery(q).define("TABLE", this.table);
            if (t2 == null) return query.mapToBean(t).findFirst();
            else return query.bindBean("t", t2).mapToBean(t).findFirst();
        });
    }

    // join order
    // get(where order.id=1 and user.id=1, join order on order.id= user.orderId, Class<T> t, T t2)
    // y chang ở trên nhưng có thể lấy where theo join ví dụ join user vs order trả ra order vs order where order.id=1 and user.id=1 trả ra user
    public Optional<T> get(String sql, String join, Class<T> t, T t2) {
        String q = "select distinct " + this.table + ".* from <TABLE> " + join + " where 0=0 " + sql;
        return JDBiConnector.get().withHandle(handle -> {
            Query query = handle.createQuery(q).define("TABLE", this.table);
            if (t2 == null) return query.mapToBean(t).findFirst();
            else return query.bindBean("t", t2).mapToBean(t).findFirst();
        });
    }

    // join nhiều bảng theo biến
    public Optional<T> get(String sql, Class<T> t, T t2, Variable.Global gl) {
        String j = "";
        if (gl != null) {
            if (gl.equals(Variable.Global.JOIN_PHONE)) {
                j = " LEFT JOIN types  on phones.typeId = types.id LEFT JOIN sales on phones.saleId = sales.id LEFT JOIN models  on phones.modelId = models.id LEFT JOIN brands on phones.brandId = brands.id LEFT JOIN phone_promot  on phones.id = phone_promot.phoneId LEFT JOIN phone_color  on phones.id = phone_color.phoneId LEFT JOIN images  on phones.id = images.phoneId left join phone_spec  on phones.id = phone_spec.phoneId ";
            }

            if (gl.equals(Variable.Global.JOIN_USER)) {

            }
        }
        String q = "select distinct " + this.table + ".* from <TABLE>" + j + " where true " + sql;
        return JDBiConnector.get().withHandle(handle -> {
            Query query = handle.createQuery(q).define("TABLE", this.table);
            if (t2 == null) return query.mapToBean(t).findFirst();
            else return query.bindBean("t", t2).mapToBean(t).findFirst();
        });
    }

    // insert 1 dòng dữ liệu trong bảng và trả ra id của  ảng nếu có
    public int insertWithId(String sql, T t) {
        try {
            return JDBiConnector.get().withHandle(handle -> {
                handle.getConnection().setAutoCommit(false); // Disable auto-commit

                try {
                    Update rb = handle.createUpdate(sql);
                    if (t != null) rb.bindBean("t", t);

                    // Thực hiện truy vấn INSERT
                    int result = rb.execute();

                    // Trả về giá trị ID được sinh ra tự động
                    Object id = handle.createQuery("SELECT LAST_INSERT_ID()").mapTo(Long.class).one();
                    return (int) (long) id;
                } catch (Exception e) {
                    handle.rollback(); // Rollback trong trường hợp xảy ra lỗi
                    throw e;
                } finally {
                    handle.getConnection().setAutoCommit(true); // Re-enable auto-commit
                }
            });
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }


    // insert dùng cho bảng ko có id chỉ trả ra có insert thành công hay thât bại
    public boolean insert(String sql, T t) {
        return update(sql, t);
    }


    //
    public boolean update(String sql, T t) {
        int i = 0;
        try {
            i = JDBiConnector.get().withHandle(handle -> {
                handle.getConnection().setAutoCommit(false); // Chuyển đổi autocommit thành false

                try {
                    Update u = handle.createUpdate(sql);
                    if (t != null)
                        u.bindBean("t", t);
                    int result = u.execute();

                    handle.commit(); // Commit thay vì rollback

                    return result;
                } catch (Exception e) {
                    handle.rollback(); // Rollback trong trường hợp xảy ra lỗi
                    throw e;
                } finally {
                    handle.getConnection().setAutoCommit(true); // Chuyển đổi lại autocommit thành true sau khi hoàn thành
                }
            });
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }

        return i != 0;
    }


    public boolean delete(String sql, T t) {
        return update(sql, t);
    }

    public List<?> listCustom(String sql, Class<T> t, Integer num, Map<String, List<Object>> map, Class<?> v) {
        String s = SELECT_ALL_PHONE + sql;
        if (num != null) s += " limit " + num;
        String finalS = s;

        return JDBiConnector.get().withHandle(handle -> {
            Query query = handle.createQuery(finalS);

            if (!map.isEmpty()) {
                List<String> keys = new ArrayList<>(map.keySet());
                for (String key : keys
                ) {
                    query.bindList(key, map.get(key));
                }
            }
            if (v != null) {
                return query.mapTo(v).list();
            } else
                return query.mapToBean(t).list();

        });


    }


}
