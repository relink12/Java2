package util;

import java.sql.*;

public class DatabaseUtil {
    private static final String URL = "jdbc:mysql://localhost:3306/student_management?useUnicode=true&characterEncoding=UTF-8&serverTimezone=Asia/Shanghai";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "123456"; // 请确保这是您MySQL的实际密码

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("MySQL驱动加载成功");

            // 测试连接
            testConnection();
        } catch (ClassNotFoundException e) {
            System.err.println("MySQL驱动加载失败: " + e.getMessage());
            e.printStackTrace();
        }
    }

    public static Connection getConnection() throws SQLException {
        try {
            Connection conn = DriverManager.getConnection(URL, USERNAME, PASSWORD);
            System.out.println("数据库连接成功");
            return conn;
        } catch (SQLException e) {
            System.err.println("数据库连接失败: " + e.getMessage());
            System.err.println("URL: " + URL);
            System.err.println("用户名: " + USERNAME);
            throw e;
        }
    }

    private static void testConnection() {
        try (Connection conn = getConnection()) {
            System.out.println("数据库连接测试成功");

            // 检查表是否存在
            checkAndCreateTables(conn);
        } catch (SQLException e) {
            System.err.println("数据库连接测试失败: " + e.getMessage());
        }
    }

    private static void checkAndCreateTables(Connection conn) {
        try {
            // 创建学生表
            String createStudentsTable = """
                CREATE TABLE IF NOT EXISTS students (
                    id INT PRIMARY KEY AUTO_INCREMENT,
                    student_id VARCHAR(20) UNIQUE NOT NULL,
                    name VARCHAR(100) NOT NULL,
                    gender ENUM('Male','Female'),
                    birth_date DATE,
                    class_name VARCHAR(50),
                    phone VARCHAR(20),
                    email VARCHAR(100),
                    photo_path VARCHAR(255),
                    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
                ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
                """;

            // 创建用户表
            String createUsersTable = """
                CREATE TABLE IF NOT EXISTS users (
                    id INT PRIMARY KEY AUTO_INCREMENT,
                    username VARCHAR(50) UNIQUE NOT NULL,
                    password VARCHAR(255) NOT NULL,
                    email VARCHAR(100),
                    role ENUM('admin','teacher','student') NOT NULL,
                    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
                ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
                """;

            try (Statement stmt = conn.createStatement()) {
                stmt.execute(createStudentsTable);
                System.out.println("学生表创建/检查完成");

                stmt.execute(createUsersTable);
                System.out.println("用户表创建/检查完成");

                // 插入初始用户数据
                insertInitialUsers(stmt);
            }

        } catch (SQLException e) {
            System.err.println("表创建失败: " + e.getMessage());
        }
    }

    private static void insertInitialUsers(Statement stmt) throws SQLException {
        // 先删除可能存在的旧数据（可选）
        String deleteSql = "DELETE FROM users WHERE username IN ('admin', 'teacher1', 'student1')";
        stmt.execute(deleteSql);

        // 插入新的用户数据（使用明文密码，稍后修复）
        String insertUsers = """
            INSERT INTO users (username, password, email, role) VALUES
            ('admin', 'admin123', 'admin@school.com', 'admin'),
            ('teacher1', 'teacher123', 'teacher1@school.com', 'teacher'),
            ('student1', 'student123', 'student1@school.com', 'student')
            """;

        int rows = stmt.executeUpdate(insertUsers);
        System.out.println("插入了 " + rows + " 个用户记录");

        // 验证插入的数据
        ResultSet rs = stmt.executeQuery("SELECT username, password, role FROM users");
        while (rs.next()) {
            System.out.println("用户: " + rs.getString("username") +
                    ", 密码: " + rs.getString("password") +
                    ", 角色: " + rs.getString("role"));
        }
        rs.close();
    }

    public static void close(Connection conn, Statement stmt, ResultSet rs) {
        try {
            if (rs != null) rs.close();
            if (stmt != null) stmt.close();
            if (conn != null) conn.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}