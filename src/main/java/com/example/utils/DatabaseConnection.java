package com.example.utils;


import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;
import java.io.InputStream;

public class DatabaseConnection {
    private static final String PROPERTIES_FILE = "/db.properties";
    private static Properties props = new Properties();

    static {
        try (InputStream is = DatabaseConnection.class.getResourceAsStream(PROPERTIES_FILE)) {
            props.load(is);
            Class.forName(props.getProperty("database.driver"));
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(
                props.getProperty("database.url"),
                props.getProperty("database.username"),
                props.getProperty("database.password")
        );
    }
}
