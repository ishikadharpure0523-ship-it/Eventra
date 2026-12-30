
package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String URL = getEnvironmentValue(
            "DB_URL",
            "jdbc:mysql://localhost:3306/eventra_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true"
    );

    private static final String USERNAME = getEnvironmentValue(
            "DB_USERNAME",
            "root"
    );

    private static String getEnvironmentValue(
            String variableName,
            String defaultValue
    ) {
        String value = System.getenv(variableName);

        if (value == null) {
            return defaultValue;
        }

        return value;
    }

    public static Connection getConnection() throws SQLException {

        String password = System.getenv("DB_PASSWORD");

        if (password == null) {
            throw new SQLException(
                    "DB_PASSWORD environment variable is not configured. "
                    + "Set it in the Tomcat Run Configuration in Eclipse."
            );
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException(
                    "MySQL JDBC driver was not found. Check the Connector/J JAR.",
                    e
            );
        }

        return DriverManager.getConnection(URL, USERNAME, password);
    }
}
