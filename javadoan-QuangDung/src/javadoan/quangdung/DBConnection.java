package javadoan.quangdung;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    public static Connection getConnection() {
        Connection conn = null;
        String url = "jdbc:mysql://localhost:3306/quanlysinhvien?useSSL=false&serverTimezone=UTC";
        String user = "root";
        String password = "admin12345"; // Điền mật khẩu MySQL của bạn vào giữa 2 dấu ngoặc kép (nếu không có thì để trống)

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(url, user, password);
            System.out.println("Ket noi CSDL thanh cong!");
        } catch (ClassNotFoundException | SQLException e) {
            System.out.println("Loi ket noi CSDL: " + e.getMessage());
        }
        return conn;
    }

    // Chạy thử file này (Shift + F6) để kiểm tra kết nối
    public static void main(String[] args) {
        getConnection();
    }
}

