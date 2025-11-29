package filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter("/*")
public class AuthFilter implements Filter {

    private static final String[] PUBLIC_PATHS = {
            "/login", "/login.jsp", "/hello-servlet",
            "/css/", "/js/", "/uploads/"
    };

    @Override
    public void doFilter(ServletRequest request, ServletResponse response,
                         FilterChain chain) throws IOException, ServletException {

        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);

        String path = httpRequest.getRequestURI().substring(httpRequest.getContextPath().length());

        // 检查是否是公开路径
        if (isPublicPath(path)) {
            chain.doFilter(request, response);
            return;
        }

        // 检查用户是否已登录
        if (session == null || session.getAttribute("username") == null) {
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/login.jsp");
            return;
        }

        // 检查角色权限
        if (!hasPermission(session, path)) {
            // 设置错误消息并重定向到无权限页面或返回主页
            session.setAttribute("error", "您没有权限执行此操作");
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/dashboard.jsp");
            return;
        }

        chain.doFilter(request, response);
    }

    private boolean isPublicPath(String path) {
        for (String publicPath : PUBLIC_PATHS) {
            if (path.startsWith(publicPath)) {
                return true;
            }
        }
        return false;
    }

    private boolean hasPermission(HttpSession session, String path) {
        String role = (String) session.getAttribute("role");

        if (role == null) return false;

        // 管理员和教师拥有所有权限
        if ("admin".equals(role) || "teacher".equals(role)) return true;

        // 学生权限 - 可以上传和下载文件，查看文件，但不能删除文件、修改学生信息
        if ("student".equals(role)) {
            // 允许的路径
            if (path.equals("/dashboard.jsp") ||
                    path.equals("/fileList") ||
                    path.equals("/download") ||
                    path.equals("/upload") ||
                    path.equals("/upload.jsp") ||
                    path.equals("/logout")) {
                return true;
            }

            // 拒绝的路径
            if (path.contains("/deleteFile") ||
                    path.contains("/addStudent") ||
                    path.contains("/updateStudent") ||
                    path.contains("/deleteStudent") ||
                    path.contains("/add_student.jsp") ||
                    path.contains("/edit_student.jsp")) {
                return false;
            }

            // 默认允许其他页面（如dashboard）
            return true;
        }

        return false;
    }
}