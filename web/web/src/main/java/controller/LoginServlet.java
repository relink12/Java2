package controller;

import dao.UserDAO;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String rememberMe = request.getParameter("rememberMe");

        System.out.println("登录尝试 - 用户名: " + username + ", 密码: " + password);

        try {
            UserDAO userDAO = new UserDAO();
            User user = userDAO.getUserByUsername(username);

            System.out.println("查询到的用户: " + (user != null ? user.getUsername() : "null"));
            if (user != null) {
                System.out.println("数据库密码: " + user.getPassword());
                System.out.println("输入密码: " + password);
            }

            // 临时使用明文密码验证
            if (user != null && password.equals(user.getPassword())) {
                // 创建session
                HttpSession session = request.getSession();
                session.setAttribute("username", username);
                session.setAttribute("role", user.getRole());
                session.setAttribute("user", user);

                // 处理"记住我"功能
                if ("on".equals(rememberMe)) {
                    Cookie usernameCookie = new Cookie("username", username);
                    usernameCookie.setMaxAge(30 * 24 * 60 * 60); // 30天
                    usernameCookie.setPath(request.getContextPath());
                    response.addCookie(usernameCookie);
                }

                System.out.println("登录成功 - 用户: " + username + ", 角色: " + user.getRole());
                response.sendRedirect("dashboard.jsp");

            } else {
                System.out.println("登录失败 - 用户名或密码错误");
                request.setAttribute("error", "用户名或密码错误！");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "系统错误: " + e.getMessage());
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}