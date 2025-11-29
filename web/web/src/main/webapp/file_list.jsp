<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="controller.FileListServlet" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    List<FileListServlet.FileInfo> fileList = (List<FileListServlet.FileInfo>) request.getAttribute("fileList");
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");

    // 获取用户角色
    String role = (String) session.getAttribute("role");
    boolean isStudent = "student".equals(role);
    boolean isTeacher = "teacher".equals(role);
    boolean isAdmin = "admin".equals(role);
    boolean canManageFiles = isAdmin || isTeacher;
    boolean canManageStudents = isAdmin || isTeacher;

    // 获取成功和错误消息
    String successMessage = (String) request.getAttribute("successMessage");
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<html>
<head>
    <title>文件管理</title>
    <style>
        body {
            font-family: 'Microsoft YaHei', Arial, sans-serif;
            margin: 0;
            padding: 0;
            background: #f8f9fa;
        }
        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .header-content {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .nav {
            background: white;
            padding: 15px 20px;
            margin-bottom: 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .nav a {
            margin-right: 20px;
            text-decoration: none;
            color: #667eea;
            font-weight: bold;
            padding: 8px 16px;
            border-radius: 5px;
            transition: background 0.3s;
        }
        .nav a:hover {
            background: #f8f9fa;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }
        .file-table {
            width: 100%;
            background: white;
            border-collapse: collapse;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            border-radius: 8px;
            overflow: hidden;
        }
        .file-table th, .file-table td {
            padding: 12px 15px;
            text-align: left;
            border-bottom: 1px solid #dee2e6;
        }
        .file-table th {
            background: #667eea;
            color: white;
            font-weight: bold;
        }
        .file-table tr:hover {
            background: #f8f9fa;
        }
        .btn {
            padding: 6px 12px;
            text-decoration: none;
            border-radius: 4px;
            border: none;
            cursor: pointer;
            font-size: 14px;
            margin-right: 5px;
            display: inline-block;
        }
        .btn-primary {
            background: #007bff;
            color: white;
        }
        .btn-danger {
            background: #dc3545;
            color: white;
        }
        .btn-success {
            background: #28a745;
            color: white;
        }
        .btn-secondary {
            background: #6c757d;
            color: white;
        }
        .empty-state {
            text-align: center;
            padding: 40px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .file-icon {
            margin-right: 8px;
        }
        .file-actions {
            white-space: nowrap;
        }
        .stats {
            background: white;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .alert {
            padding: 15px;
            margin: 20px 0;
            border-radius: 5px;
            border: 1px solid transparent;
        }
        .alert-success {
            background: #d4edda;
            color: #155724;
            border-color: #c3e6cb;
        }
        .alert-danger {
            background: #f8d7da;
            color: #721c24;
            border-color: #f5c6cb;
        }
        .permission-hint {
            background: #e9ecef;
            padding: 15px;
            border-radius: 5px;
            margin: 20px 0;
            font-size: 14px;
            color: #6c757d;
        }
        .disabled-action {
            background: #6c757d !important;
            color: white;
            cursor: not-allowed;
            opacity: 0.6;
        }
        .role-badge {
            display: inline-block;
            padding: 3px 8px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: bold;
            margin-left: 10px;
        }
        .role-admin { background: #dc3545; color: white; }
        .role-teacher { background: #007bff; color: white; }
        .role-student { background: #20c997; color: white; }
        .user-info {
            background: rgba(255,255,255,0.1);
            padding: 10px 15px;
            border-radius: 5px;
        }
    </style>
</head>
<body>
<div class="header">
    <div class="header-content">
        <h1>文件管理
            <span class="role-badge <%= "role-" + role %>">
                    <%= "admin".equals(role) ? "管理员" : ("teacher".equals(role) ? "教师" : "学生") %>
                </span>
        </h1>
        <div class="user-info">
            欢迎, <%= session.getAttribute("username") %>!
            <a href="logout" style="color: white; margin-left: 15px; text-decoration: underline;">退出登录</a>
        </div>
    </div>
</div>

<div class="nav">
    <div class="container">
        <a href="dashboard.jsp">首页</a>
        <a href="upload.jsp">文件上传</a>
        <a href="fileList">文件列表</a>
        <% if (canManageStudents) { %>
        <a href="add_student.jsp">添加学生</a>
        <% } %>
    </div>
</div>

<div class="container">
    <%-- 显示消息 --%>
    <% if (successMessage != null) { %>
    <div class="alert alert-success">
        <strong>✅ 成功：</strong> <%= successMessage %>
    </div>
    <% } %>

    <% if (errorMessage != null) { %>
    <div class="alert alert-danger">
        <strong>❌ 错误：</strong> <%= errorMessage %>
    </div>
    <% } %>

    <%-- 学生权限提示 --%>
    <% if (isStudent) { %>
    <div class="permission-hint">
        <strong>提示：</strong> 您当前是学生角色，可以上传、查看和下载文件，但无法删除文件。
    </div>
    <% } %>

    <div class="stats">
        <h3>📊 文件统计</h3>
        <p>总文件数: <strong><%= fileList != null ? fileList.size() : 0 %></strong> 个文件</p>
        <% if (isStudent) { %>
        <p><small>您可以上传、查看和下载文件</small></p>
        <% } else { %>
        <p><small>您可以上传新文件和管理现有文件</small></p>
        <% } %>
    </div>

    <% if (fileList == null || fileList.isEmpty()) { %>
    <div class="empty-state">
        <h2>📁 暂无文件</h2>
        <p>还没有上传任何文件</p>
        <a href="upload.jsp" class="btn btn-success">上传文件</a>
    </div>
    <% } else { %>

    <div style="background: white; padding: 20px; border-radius: 8px; margin-bottom: 20px; box-shadow: 0 2px 10px rgba(0,0,0,0.1);">
        <h2>📋 文件列表</h2>
        <table class="file-table">
            <thead>
            <tr>
                <th width="40%">文件名</th>
                <th width="15%">大小</th>
                <th width="25%">修改时间</th>
                <th width="20%">操作</th>
            </tr>
            </thead>
            <tbody>
            <% for (FileListServlet.FileInfo file : fileList) { %>
            <tr>
                <td>
                            <span class="file-icon">
                                <%
                                    String fileName = file.getName().toLowerCase();
                                    if (fileName.endsWith(".jpg") || fileName.endsWith(".jpeg") || fileName.endsWith(".png") || fileName.endsWith(".gif")) {
                                %>
                                    🖼️
                                <% } else if (fileName.endsWith(".pdf")) { %>
                                    📄
                                <% } else if (fileName.endsWith(".doc") || fileName.endsWith(".docx")) { %>
                                    📝
                                <% } else if (fileName.endsWith(".xls") || fileName.endsWith(".xlsx")) { %>
                                    📊
                                <% } else if (fileName.endsWith(".zip") || fileName.endsWith(".rar")) { %>
                                    📦
                                <% } else { %>
                                    📎
                                <% } %>
                            </span>
                    <%= file.getName() %>
                </td>
                <td><%= file.getSize() %></td>
                <td><%= sdf.format(file.getLastModified()) %></td>
                <td class="file-actions">
                    <a href="download?file=<%= file.getName() %>" class="btn btn-primary">下载</a>
                    <% if (canManageFiles) { %>
                    <a href="javascript:void(0)"
                       onclick="confirmDelete('<%= file.getName() %>')"
                       class="btn btn-danger">删除</a>
                    <% } else { %>
                    <span class="btn disabled-action">删除</span>
                    <% } %>
                </td>
            </tr>
            <% } %>
            </tbody>
        </table>
    </div>

    <div style="text-align: center; margin-top: 20px;">
        <a href="upload.jsp" class="btn btn-success">上传新文件</a>
        <a href="dashboard.jsp" class="btn btn-secondary">返回首页</a>
    </div>
    <% } %>
</div>

<script>
    // 自定义确认删除函数（仅对管理员和教师有效）
    function confirmDelete(fileName) {
        <% if (canManageFiles) { %>
        if (confirm('确定要删除文件 "' + fileName + '" 吗？此操作不可恢复！')) {
            showLoading('正在删除文件...');
            window.location.href = 'deleteFile?file=' + encodeURIComponent(fileName);
        }
        <% } else { %>
        alert('您没有删除文件的权限');
        <% } %>
    }

    // 显示加载提示
    function showLoading(message) {
        const loadingDiv = document.createElement('div');
        loadingDiv.id = 'loadingMessage';
        loadingDiv.style.cssText = `
                position: fixed;
                top: 50%;
                left: 50%;
                transform: translate(-50%, -50%);
                background: rgba(0,0,0,0.8);
                color: white;
                padding: 20px;
                border-radius: 8px;
                z-index: 1000;
                font-size: 16px;
            `;
        loadingDiv.innerHTML = `
                <div style="display: flex; align-items: center;">
                    <div style="width: 20px; height: 20px; border: 2px solid #fff; border-top: 2px solid transparent; border-radius: 50%; animation: spin 1s linear infinite; margin-right: 10px;"></div>
                    ${message}
                </div>
                <style>
                    @keyframes spin {
                        0% { transform: rotate(0deg); }
                        100% { transform: rotate(360deg); }
                    }
                </style>
            `;
        document.body.appendChild(loadingDiv);
    }

    // 页面加载完成后自动隐藏消息
    document.addEventListener('DOMContentLoaded', function() {
        // 5秒后自动隐藏成功消息
        const successAlert = document.querySelector('.alert-success');
        if (successAlert) {
            setTimeout(() => {
                successAlert.style.opacity = '0';
                setTimeout(() => {
                    successAlert.style.display = 'none';
                }, 500);
            }, 5000);
        }

        // 10秒后自动隐藏错误消息
        const errorAlert = document.querySelector('.alert-danger');
        if (errorAlert) {
            setTimeout(() => {
                errorAlert.style.opacity = '0';
                setTimeout(() => {
                    errorAlert.style.display = 'none';
                }, 500);
            }, 10000);
        }
    });
</script>
</body>
</html>