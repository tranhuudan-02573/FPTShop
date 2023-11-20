package vn.edu.hcmuaf.fit.db;

import java.io.IOException;
import java.util.Properties;

public class DBProperties {
    private static final Properties db = new Properties();

    static {
        try {
            db.load(DBProperties.class.getClassLoader().getResourceAsStream("db.properties"));
        } catch (IOException e) {
            e.printStackTrace();
            throw new RuntimeException(e);
        }
    }

    public static String getDBHost() {
//        return db.get("db.host").toString();
        return System.getenv("DB_HOST");
    }

    public static String getDBPort() {
//        return db.get("db.port").toString();
        return System.getenv("DB_PORT");
    }

    public static String getDBUsername() {
//        return db.get("db.username").toString();
        return System.getenv("DB_USERNAME");
    }

    public static String getDBPassword() {
//        return db.get("db.password").toString();
        return System.getenv("DB_PASSWORD");
    }

    public static String getDBDatabaseName() {
//        return db.get("db.databaseName").toString();
        return System.getenv("DB_DATABASE_NAME");
    }

    public static String getS3SecretKey() {
        return db.get("aws.s3.secretKey").toString();
    }

    public static String getBucketName() {
        return db.get("aws.s3.bucketName").toString();
    }

    public static String getS3AccessKey() {
        return db.get("aws.s3.accessKey").toString();
    }

    public static String getS3Domain() {
        return db.get("aws.s3.domain").toString();
    }

    public static String getMailFrom() {
        return db.get("mail.from").toString();
    }

    public static String getMailPassword() {
        return db.get("mail.password").toString();
    }

    public static String getMailHost() {
        return db.get("mail.host").toString();
    }

    public static String getMailPort() {
        return db.get("mail.port").toString();
    }


}