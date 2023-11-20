package vn.edu.hcmuaf.fit.api.imageColor;

import vn.edu.hcmuaf.fit.dao.AbstractDAO;

import java.sql.Timestamp;

public class ImageColorDAO extends AbstractDAO<ImageColor> {
    public ImageColorDAO() {
        super("image_color");
    }
    private static ImageColorDAO instance;
    public static ImageColorDAO getInstance() {
        if (instance == null) {
            instance = new ImageColorDAO();
        }
        return instance;
    }
    public int save(ImageColor i) {
        i.setCreated_at(new Timestamp(System.currentTimeMillis()));
        i.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        return insertWithId("insert into image_color(phone_colorId,name, `link`, created_at, updated_at) " +
                "values (:t.phone_colorId,:t.name, :t.link, :t.created_at, :t.updated_at)", i);
    }

    public boolean update(ImageColor i) {
        i.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        return update("update image_color set phoneId=:t.phoneId, colorId=:t.colorId, link=:t.link," +
                " updated_at=:t.updated_at where id=:t.id", i);
    }

    public void delete(ImageColor i) {
        update("delete from image_color where id=t:id", i);
    }
}
