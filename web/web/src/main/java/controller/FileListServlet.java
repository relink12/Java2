package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/fileList")
public class FileListServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 检查是否有从其他Servlet转发过来的消息
        String successMessage = (String) request.getAttribute("success");
        String errorMessage = (String) request.getAttribute("error");

        // 如果是从DeleteFileServlet转发过来的，设置相应的属性
        if (successMessage != null) {
            request.setAttribute("successMessage", successMessage);
        }
        if (errorMessage != null) {
            request.setAttribute("errorMessage", errorMessage);
        }

        String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";
        File uploadDir = new File(uploadPath);

        List<FileInfo> fileList = new ArrayList<>();

        // 检查上传目录是否存在
        if (!uploadDir.exists()) {
            uploadDir.mkdirs(); // 如果不存在就创建
        } else {
            // 获取目录中的所有文件
            File[] files = uploadDir.listFiles();

            if (files != null) {
                for (File file : files) {
                    if (file.isFile()) {
                        FileInfo fileInfo = new FileInfo();
                        fileInfo.setName(file.getName());
                        fileInfo.setSize(formatFileSize(file.length()));
                        fileInfo.setLastModified(new java.util.Date(file.lastModified()));
                        fileInfo.setPath("uploads/" + file.getName());

                        fileList.add(fileInfo);
                    }
                }
            }
        }

        // 按修改时间排序，最新的在前面
        fileList.sort((f1, f2) -> f2.getLastModified().compareTo(f1.getLastModified()));

        request.setAttribute("fileList", fileList);
        request.getRequestDispatcher("file_list.jsp").forward(request, response);
    }

    private String formatFileSize(long size) {
        if (size <= 0) return "0 B";

        final String[] units = new String[]{"B", "KB", "MB", "GB"};
        int digitGroups = (int) (Math.log10(size) / Math.log10(1024));

        return String.format("%.1f %s", size / Math.pow(1024, digitGroups), units[digitGroups]);
    }

    // 文件信息内部类
    public static class FileInfo {
        private String name;
        private String size;
        private java.util.Date lastModified;
        private String path;

        // Getter和Setter
        public String getName() { return name; }
        public void setName(String name) { this.name = name; }

        public String getSize() { return size; }
        public void setSize(String size) { this.size = size; }

        public java.util.Date getLastModified() { return lastModified; }
        public void setLastModified(java.util.Date lastModified) { this.lastModified = lastModified; }

        public String getPath() { return path; }
        public void setPath(String path) { this.path = path; }
    }
}