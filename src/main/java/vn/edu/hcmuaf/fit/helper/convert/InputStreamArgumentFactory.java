package vn.edu.hcmuaf.fit.helper.convert;

import org.jdbi.v3.core.argument.AbstractArgumentFactory;
import org.jdbi.v3.core.argument.Argument;
import org.jdbi.v3.core.config.ConfigRegistry;
import org.jdbi.v3.core.statement.StatementContext;

import java.io.InputStream;
import java.sql.JDBCType;
import java.sql.Types;

public class InputStreamArgumentFactory extends AbstractArgumentFactory<InputStream> {

    public InputStreamArgumentFactory() {
        super(Types.BLOB);
    }

    @Override
    protected Argument build(InputStream value, ConfigRegistry config) {
        return (position, statement, ctx) -> statement.setBlob(position, value);
    }
}
