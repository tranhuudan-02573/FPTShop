package vn.edu.hcmuaf.fit.api.cer;

import org.jdbi.v3.core.mapper.RowMapper;
import org.jdbi.v3.core.statement.StatementContext;
import vn.edu.hcmuaf.fit.api.cer.Certificate;

import java.io.InputStream;
import java.sql.ResultSet;
import java.sql.SQLException;

public class CertificateRowMapper implements RowMapper<Certificate> {

    @Override
    public Certificate map(ResultSet rs, StatementContext ctx) throws SQLException {
        Certificate certificate = new Certificate();
        certificate.setUserId(rs.getInt("userId"));
        certificate.setStartDate(rs.getTimestamp("startDate"));
        certificate.setEndDate(rs.getTimestamp("endDate"));
        if (rs.getBlob("data") != null) {
            certificate.setData(rs.getBlob("data").getBinaryStream());
        }
        certificate.setStatus(rs.getString("status"));
        certificate.setCreated_at(rs.getTimestamp("created_at"));
        certificate.setUpdated_at(rs.getTimestamp("updated_at"));
        if (rs.getBlob("publicKey") != null) {
            certificate.setPublicKey(rs.getBlob("publicKey").getBinaryStream());
        }
        return certificate;
    }
}
