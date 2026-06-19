package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import exception.CustomException;

/**
 * UTILITY KONEKSI DATABASE JDBC NATIVE
 */
public class DatabaseConnection {
    // Sesuaikan dengan konfigurasi MySQL lokal Anda
    private static final String URL = "jdbc:mysql://localhost:3306/kasir_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
    private static final String USERNAME = "root";
    private static final String PASSWORD = ""; // Kosongkan atau isi sesuai password MySQL Anda

    static {
        try {
            // Load Driver MySQL JDBC
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // Auto alter menu_items table to add is_active column for soft deletes (ignoring duplicate column error)
            try (Connection conn = DriverManager.getConnection(URL, USERNAME, PASSWORD);
                 java.sql.Statement stmt = conn.createStatement()) {
                stmt.executeUpdate("ALTER TABLE menu_items ADD COLUMN is_active TINYINT DEFAULT 1");
                System.out.println("Auto-migration: is_active column successfully checked/added to menu_items.");
            } catch (SQLException e) {
                // Error Code 1060 is "Duplicate column name", safe to ignore
                if (e.getErrorCode() != 1060) {
                    System.err.println("Auto-migration notice/warning: " + e.getMessage());
                }
            }
        } catch (ClassNotFoundException e) {
            System.err.println("Gagal menemukan MySQL JDBC Driver! " + e.getMessage());
        }
    }

    /**
     * Membuka koneksi database MySQL.
     * @return Connection object.
     * @throws CustomException Jika koneksi gagal (Kategori: Database connection failed).
     */
    public static Connection getConnection() throws CustomException {
        try {
            return DriverManager.getConnection(URL, USERNAME, PASSWORD);
        } catch (SQLException e) {
            throw new CustomException("Gagal terhubung ke database kasir_db! Pastikan server MySQL berjalan.", e);
        }
    }
}
