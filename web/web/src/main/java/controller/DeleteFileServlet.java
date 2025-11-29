package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;

@WebServlet("/deleteFile")
public class DeleteFileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fileName = request.getParameter("file");
        System.out.println("开始删除文件: " + fileName);

        if (fileName == null || fileName.trim().isEmpty()) {
            System.out.println("错误：文件名为空");
            request.setAttribute("error", "文件名不能为空");
            request.getRequestDispatcher("fileList").forward(request, response);
            return;
        }

        // 防止目录遍历攻击
        if (fileName.contains("..") || fileName.contains("/") || fileName.contains("\\")) {
            System.out.println("错误：无效的文件名");
            request.setAttribute("error", "无效的文件名");
            request.getRequestDispatcher("fileList").forward(request, response);
            return;
        }

        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File file = new File(uploadPath + File.separator + fileName);

        if (!file.exists()) {
            System.out.println("错误：文件不存在 - " + file.getAbsolutePath());
            request.setAttribute("error", "文件不存在: " + fileName);
            request.getRequestDispatcher("fileList").forward(request, response);
            return;
        }

        try {
            if (file.delete()) {
                System.out.println("文件删除成功: " + fileName);
                request.setAttribute("success", "文件删除成功: " + fileName);
            } else {
                System.out.println("文件删除失败");
                request.setAttribute("error", "文件删除失败: " + fileName);
            }
        } catch (SecurityException e) {
            e.printStackTrace();
            System.out.println("安全异常: " + e.getMessage());
            request.setAttribute("error", "没有权限删除文件: " + fileName);
        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("删除异常: " + e.getMessage());
            request.setAttribute("error", "删除文件时发生错误: " + e.getMessage());
        }

        // 转发回文件列表页面
        request.getRequestDispatcher("fileList").forward(request, response);
    }
}