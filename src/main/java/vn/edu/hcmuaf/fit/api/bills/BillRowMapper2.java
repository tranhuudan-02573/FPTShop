package vn.edu.hcmuaf.fit.api.bills;

import org.jdbi.v3.core.mapper.RowMapper;
import org.jdbi.v3.core.statement.StatementContext;

import java.io.InputStream;
import java.sql.ResultSet;
import java.sql.SQLException;

public class BillRowMapper2 implements RowMapper<Bill> {
    @Override
    public Bill map(ResultSet rs, StatementContext ctx) throws SQLException {
        Bill bill = new Bill();
        bill.setUserId(rs.getInt("user_id"));
        bill.setData(rs.getBinaryStream("data"));
        bill.setTimestamp(rs.getLong("timestamp"));
        bill.setDataSign(rs.getBinaryStream("data_sign"));
        bill.setStatus(rs.getString("status"));

        return bill;
    }
}
