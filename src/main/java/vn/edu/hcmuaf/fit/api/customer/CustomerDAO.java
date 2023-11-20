package vn.edu.hcmuaf.fit.api.customer;

import vn.edu.hcmuaf.fit.dao.AbstractDAO;

import java.sql.Timestamp;

public class CustomerDAO extends AbstractDAO<Customer> {
    public CustomerDAO() {
        super("customers");
    }
    private static CustomerDAO instance;
    public static CustomerDAO getInstance() {
        if (instance == null) {
            instance = new CustomerDAO( );
        }
        return instance;
    }
    public int save(Customer customer) {
        customer.setCreated_at(new Timestamp(System.currentTimeMillis()));
        customer.setUpdated_at(new Timestamp(System.currentTimeMillis()));
        return insertWithId(" insert into customers (name,email,phone,address,created_at,updated_at,gender) " +
                "values (:t.name,:t.email,:t.phone,:t.address,:t.created_at,:t.updated_at,:t.gender)", customer);

    }

    public Integer getID(String cusEmail) {
        try {
            return Integer.parseInt(getCustom("id", "and email='" + cusEmail + "'"));
        } catch (Exception e) {
            return null;
        }

    }

}
