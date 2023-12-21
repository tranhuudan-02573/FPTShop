package vn.edu.hcmuaf.fit.api.bills;

import org.jdbi.v3.core.mapper.RowMapper;
import org.jdbi.v3.core.statement.StatementContext;
import vn.edu.hcmuaf.fit.api.cer.Certificate;

import java.sql.ResultSet;
import java.sql.SQLException;

public class BillRowMapper implements RowMapper<Bill> {

    @Override
    public Bill map(ResultSet rs, StatementContext ctx) throws SQLException {
        Bill bill = new Bill();
        bill.setTimestamp(rs.getLong("timestamp"));
        bill.setUserId(rs.getInt("userId"));
        if (rs.getBlob("data") != null) {
            bill.setData(rs.getBlob("data").getBinaryStream());
        }
//        bill.setData(rs.getBlob("data").getBinaryStream());
        bill.setCreated_at(rs.getTimestamp("created_at"));
        bill.setUpdated_at(rs.getTimestamp("updated_at"));
        bill.setStatus(rs.getString("status"));
        if (rs.getBlob("data_sign") != null) {
            bill.setDataSign(rs.getBlob("data_sign").getBinaryStream());
        }
//        bill.setDataSign(rs.getBlob("data_sign").getBinaryStream());
        return bill;
    }
}
