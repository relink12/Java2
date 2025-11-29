package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.File;
import java.io.IOException;

@WebServlet("/upload")
@MultipartConfig(
        maxFileSize = 1024 * 1024 * 5,      // 5MB
        maxRequestSize = 1024 * 1024 * 10,  // 10MB
        fileSizeThreshold = 1024 * 1024     // 1MB
)
public class FileUploadServlet extends HttpServlet {
    private static final String UPLOAD_DIRECTORY = "uploads";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        System.out.println("开始处理文件上传请求...");

        // 检查是否是multipart/form-data类型
        if (!isMultipart(request)) {
            System.out.println("错误：表单必须包含enctype=multipart/form-data");
            request.setAttribute("error", "表单必须包含enctype=multipart/form-data");
            request.getRequestDispatcher("upload.jsp").forward(request, response);
            return;
        }

        // 构建上传路径
        String uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIRECTORY;
        System.out.println("上传路径: " + uploadPath);

        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            boolean created = uploadDir.mkdirs();
            System.out.println("创建上传目录: " + (created ? "成功" : "失败"));
        }

        String fileName = null;
        try {
            // 处理文件部分
            for (Part part : request.getParts()) {
                fileName = getFileName(part);
                System.out.println("检测到文件: " + fileName);

                if (fileName != null && !fileName.isEmpty()) {
                    // 安全处理文件名
                    fileName = makeSafeFileName(fileName);
                    String filePath = uploadPath + File.separator + fileName;
                    System.out.println("保存文件到: " + filePath);

                    part.write(filePath);

                    // 检查文件是否真的保存成功
                    File savedFile = new File(filePath);
                    if (savedFile.exists()) {
                        System.out.println("文件上传成功: " + fileName + ", 大小: " + savedFile.length() + " bytes");

                        // 设置成功消息，停留在当前页面
                        request.setAttribute("success", "文件上传成功: " + fileName);
                        request.setAttribute("filePath", UPLOAD_DIRECTORY + "/" + fileName);
                        request.setAttribute("fileName", fileName);
                        request.setAttribute("fileSize", formatFileSize(savedFile.length()));

                    } else {
                        System.out.println("文件保存失败: " + filePath);
                        request.setAttribute("error", "文件保存失败");
                    }
                    break; // 只处理第一个文件
                }
            }

            // 如果没有找到文件
            if (fileName == null || fileName.isEmpty()) {
                System.out.println("未找到上传的文件");
                request.setAttribute("error", "请选择要上传的文件");
            }

        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("文件上传异常: " + e.getMessage());
            request.setAttribute("error", "文件上传失败: " + e.getMessage());
        }

        // 始终转发回upload.jsp页面
        request.getRequestDispatcher("upload.jsp").forward(request, response);
    }

    private boolean isMultipart(HttpServletRequest request) {
        String contentType = request.getContentType();
        boolean isMultipart = contentType != null && contentType.toLowerCase().startsWith("multipart/");
        System.out.println("Content-Type: " + contentType + ", isMultipart: " + isMultipart);
        return isMultipart;
    }

    private String getFileName(Part part) {
        String contentDisposition = part.getHeader("content-disposition");
        System.out.println("Content-Disposition: " + contentDisposition);

        if (contentDisposition == null) {
            return null;
        }

        String[] tokens = contentDisposition.split(";");
        for (String token : tokens) {
            if (token.trim().startsWith("filename")) {
                String fileName = token.substring(token.indexOf("=") + 2, token.length() - 1);
                System.out.println("解析出的文件名: " + fileName);
                return fileName;
            }
        }
        return null;
    }

    // 安全处理文件名，防止路径遍历攻击
    private String makeSafeFileName(String fileName) {
        // 移除路径信息，只保留文件名
        String safeName = new File(fileName).getName();

        // 替换可能引起问题的字符
        safeName = safeName.replaceAll("[^a-zA-Z0-9.\\-]", "_");

        System.out.println("安全文件名: " + safeName);
        return safeName;
    }

    // 格式化文件大小
    private String formatFileSize(long size) {
        if (size <= 0) return "0 B";

        final String[] units = new String[]{"B", "KB", "MB", "GB"};
        int digitGroups = (int) (Math.log10(size) / Math.log10(1024));

        return String.format("%.1f %s", size / Math.pow(1024, digitGroups), units[digitGroups]);
    }
}