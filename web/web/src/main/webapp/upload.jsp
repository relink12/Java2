<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  // 获取用户角色
  String role = (String) session.getAttribute("role");
  boolean canManageStudents = "admin".equals(role) || "teacher".equals(role);
%>
<html>
<head>
  <title>文件上传</title>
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
      max-width: 600px;
      margin: 0 auto;
      padding: 0 20px;
    }
    .upload-container {
      background: white;
      padding: 30px;
      border-radius: 8px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }
    h2 {
      color: #333;
      margin-bottom: 20px;
      border-bottom: 2px solid #007bff;
      padding-bottom: 10px;
    }
    .form-group {
      margin-bottom: 20px;
    }
    label {
      display: block;
      margin-bottom: 5px;
      color: #555;
      font-weight: bold;
    }
    input[type="file"] {
      width: 100%;
      padding: 10px;
      border: 2px dashed #ddd;
      border-radius: 4px;
      box-sizing: border-box;
      background: #f8f9fa;
    }
    .btn-upload {
      padding: 12px 30px;
      background: #007bff;
      color: white;
      border: none;
      border-radius: 4px;
      font-size: 16px;
      cursor: pointer;
      width: 100%;
    }
    .btn-upload:hover {
      background: #0056b3;
    }
    .btn-upload:disabled {
      background: #6c757d;
      cursor: not-allowed;
    }
    .message {
      padding: 15px;
      margin: 20px 0;
      border-radius: 4px;
    }
    .success {
      background: #d4edda;
      color: #155724;
      border: 1px solid #c3e6cb;
    }
    .error {
      background: #f8d7da;
      color: #721c24;
      border: 1px solid #f5c6cb;
    }
    .info {
      background: #d1ecf1;
      color: #0c5460;
      border: 1px solid #bee5eb;
    }
    .btn {
      padding: 10px 15px;
      text-decoration: none;
      border-radius: 4px;
      color: white;
      display: inline-block;
      margin: 5px;
    }
    .btn-primary { background: #007bff; }
    .btn-success { background: #28a745; }
    .btn-secondary { background: #6c757d; }
    .success-details {
      background: #f8f9fa;
      padding: 15px;
      border-radius: 5px;
      margin: 10px 0;
      border-left: 4px solid #28a745;
    }
    .file-info {
      display: flex;
      justify-content: space-between;
      margin: 5px 0;
    }
    .file-info-label {
      font-weight: bold;
      color: #555;
    }
    .file-info-value {
      color: #333;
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
  </style>
</head>
<body>
<div class="header">
  <div class="header-content">
    <h1>文件上传
      <span class="role-badge <%= "role-" + role %>">
          <%= "admin".equals(role) ? "管理员" : ("teacher".equals(role) ? "教师" : "学生") %>
        </span>
    </h1>
    <div style="color: white;">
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
  <div class="upload-container">
    <h2>文件上传</h2>

    <div class="message info">
      <strong>上传说明：</strong><br>
      • 支持所有类型的文件<br>
      • 单个文件最大 5MB<br>
      • 上传成功后会显示在本页面
    </div>

    <%-- 显示成功消息 --%>
    <% if (request.getAttribute("success") != null) { %>
    <div class="message success">
      <div style="display: flex; align-items: center; margin-bottom: 10px;">
        <span style="font-size: 20px; margin-right: 10px;">✅</span>
        <strong style="font-size: 16px;"><%= request.getAttribute("success") %></strong>
      </div>

      <% if (request.getAttribute("fileName") != null) { %>
      <div class="success-details">
        <div class="file-info">
          <span class="file-info-label">文件名:</span>
          <span class="file-info-value"><%= request.getAttribute("fileName") %></span>
        </div>
        <% if (request.getAttribute("fileSize") != null) { %>
        <div class="file-info">
          <span class="file-info-label">文件大小:</span>
          <span class="file-info-value"><%= request.getAttribute("fileSize") %></span>
        </div>
        <% } %>
      </div>
      <% } %>

      <div style="margin-top: 15px;">
        <% if (request.getAttribute("filePath") != null) { %>
        <a href="download?file=<%= request.getAttribute("filePath") %>" class="btn btn-primary">下载文件</a>
        <% } %>
        <a href="fileList" class="btn btn-success">查看所有文件</a>
        <a href="upload.jsp" class="btn btn-secondary">继续上传</a>
      </div>
    </div>
    <% } %>

    <%-- 显示错误消息 --%>
    <% if (request.getAttribute("error") != null) { %>
    <div class="message error">
      <div style="display: flex; align-items: center;">
        <span style="font-size: 20px; margin-right: 10px;">❌</span>
        <strong><%= request.getAttribute("error") %></strong>
      </div>
    </div>
    <% } %>

    <div class="upload-form">
      <form action="upload" method="post" enctype="multipart/form-data" id="uploadForm">
        <div class="form-group">
          <label>选择文件:</label>
          <input type="file" name="file" id="fileInput" required>
        </div>
        <div class="form-group">
          <button type="submit" class="btn-upload" id="uploadBtn">上传文件</button>
        </div>
      </form>
    </div>

    <div style="margin-top: 20px; text-align: center;">
      <a href="fileList" class="btn btn-success">查看所有文件</a>
      <a href="dashboard.jsp" class="btn btn-secondary">返回主页</a>
    </div>
  </div>
</div>

<script>
  document.addEventListener('DOMContentLoaded', function() {
    const form = document.getElementById('uploadForm');
    const fileInput = document.getElementById('fileInput');
    const uploadBtn = document.getElementById('uploadBtn');

    // 文件选择时显示文件信息
    fileInput.addEventListener('change', function() {
      if (this.files.length > 0) {
        const file = this.files[0];
        const fileSize = (file.size / (1024 * 1024)).toFixed(2);
        console.log('选择的文件:', file.name, '大小:', fileSize + 'MB');

        // 检查文件大小
        if (file.size > 5 * 1024 * 1024) {
          alert('文件大小不能超过 5MB');
          this.value = '';
          return;
        }
      }
    });

    // 表单提交时显示加载状态
    form.addEventListener('submit', function(e) {
      const file = fileInput.files[0];
      if (!file) {
        e.preventDefault();
        alert('请选择要上传的文件');
        return;
      }

      console.log('开始上传文件:', file.name);
      uploadBtn.disabled = true;
      uploadBtn.textContent = '上传中...';

      // 3秒后恢复按钮状态（防止重复提交）
      setTimeout(() => {
        uploadBtn.disabled = false;
        uploadBtn.textContent = '上传文件';
      }, 3000);
    });
  });
</script>
</body>
</html>