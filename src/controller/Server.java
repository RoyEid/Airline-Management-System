package controller;

import com.mysql.cj.jdbc.MysqlDataSource;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

public class Server {

    // One connection for the whole program. It is opened again when it is closed or lost.
    private static Connection connection;

    public Connection createConnection() {
        synchronized (Server.class) {
            try {
                if (connection == null || !connection.isValid(2)) {
                    connection = open();
                }
            } catch (SQLException ex) {
                connection = null;
                Logger.getLogger(Server.class.getName()).log(Level.SEVERE, null, ex);
            }

            return connection;
        }
    }

    private static Connection open() throws SQLException {
        MysqlDataSource mds = new MysqlDataSource();
        mds.setServerName(setting("AIRLINE_DB_HOST", "localhost"));
        mds.setPortNumber(Integer.parseInt(setting("AIRLINE_DB_PORT", "3306")));
        mds.setDatabaseName(setting("AIRLINE_DB_NAME", "airline_management_system"));
        mds.setUser(setting("AIRLINE_DB_USER", "root"));
        mds.setPassword(setting("AIRLINE_DB_PASSWORD", ""));
        mds.setDontTrackOpenResources(true); // finished queries must not stay in memory
        return mds.getConnection();
    }

    // The standard values fit XAMPP. An environment variable replaces them.
    private static String setting(String name, String standard) {
        String value = System.getenv(name);
        return value == null || value.isEmpty() ? standard : value;
    }
}
