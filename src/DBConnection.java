import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    // PostgreSQL connection details
    private static final String URL = "jdbc:postgresql://localhost:5432/school_management";
    private static final String USERNAME = "postgres";
    private static final String PASSWORD = "1234"; // CHANGE THIS!
    
    public static Connection getConnection() {
        try {
            // Load PostgreSQL driver
            Class.forName("org.postgresql.Driver");
            
            // Create connection
            Connection connection = DriverManager.getConnection(URL, USERNAME, PASSWORD);
            System.out.println("✅ Connected to PostgreSQL successfully!");
            return connection;
            
        } catch (ClassNotFoundException e) {
            System.err.println("❌ PostgreSQL driver not found!");
            System.err.println("Make sure you added postgresql-42.7.3.jar to your project!");
            e.printStackTrace();
            return null;
        } catch (SQLException e) {
            System.err.println("❌ Failed to connect to database!");
            System.err.println("URL: " + URL);
            System.err.println("Error: " + e.getMessage());
            e.printStackTrace();
            return null;
        }
    }
    
    // Test method
    public static void testConnection() {
        System.out.println("=== Testing Database Connection ===");
        System.out.println("URL: " + URL);
        System.out.println("Username: " + USERNAME);
        
        Connection conn = getConnection();
        if (conn != null) {
            System.out.println("✅ SUCCESS: Connected to PostgreSQL!");
            try {
                conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        } else {
            System.out.println("❌ FAILED: Could not connect!");
        }
    }
    
    public static void main(String[] args) {
        testConnection();
    }
}