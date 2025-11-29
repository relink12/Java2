package util;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Base64;

public class PasswordUtil {

    // 简化版本 - 使用SHA-256哈希（仅用于学习项目）
    public static String hashPassword(String plainPassword) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(plainPassword.getBytes());
            return Base64.getEncoder().encodeToString(hash);
        } catch (NoSuchAlgorithmException e) {
            // 如果SHA-256不可用，返回简单编码
            return Base64.getEncoder().encodeToString(plainPassword.getBytes());
        }
    }

    // 验证密码
    public static boolean checkPassword(String plainPassword, String hashedPassword) {
        if (plainPassword == null || hashedPassword == null) {
            return false;
        }
        String newHash = hashPassword(plainPassword);
        return newHash.equals(hashedPassword);
    }

    // 测试方法
    public static void main(String[] args) {
        String password = "admin123";
        String hashed = hashPassword(password);
        System.out.println("Original: " + password);
        System.out.println("Hashed: " + hashed);
        System.out.println("Check: " + checkPassword(password, hashed));
        System.out.println("Check wrong: " + checkPassword("wrong", hashed));
    }
}