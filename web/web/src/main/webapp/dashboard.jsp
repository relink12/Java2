<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="dao.StudentDAO" %>
<%@ page import="model.Student" %>
<%@ page import="java.util.List" %>
<%
  // 获取学生列表
  StudentDAO studentDAO = new StudentDAO();
  List<Student> students = studentDAO.getAllStudents();

  String message = (String) session.getAttribute("message");
  String error = (String) session.getAttribute("error");

  // 获取用户角色
  String role = (String) session.getAttribute("role");
  boolean isStudent = "student".equals(role);
  boolean isTeacher = "teacher".equals(role);
  boolean isAdmin = "admin".equals(role);
  boolean canManageStudents = isAdmin || isTeacher;

  // 清除session中的消息
  if (message != null) session.removeAttribute("message");
  if (error != null) session.removeAttribute("error");
%>
<html>
<head>
  <title>学生信息管理系统 - 主页</title>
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
    table {
      width: 100%;
      border-collapse: collapse;
      background: white;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
      border-radius: 8px;
      overflow: hidden;
    }
    th, td {
      border: 1px solid #dee2e6;
      padding: 12px;
      text-align: left;
    }
    th {
      background: #667eea;
      color: white;
      font-weight: bold;
    }
    tr:nth-child(even) {
      background: #f8f9fa;
    }
    tr:hover {
      background: #e9ecef;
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
    .btn-primary { background: #007bff; color: white; }
    .btn-danger { background: #dc3545; color: white; }
    .btn-success { background: #28a745; color: white; }
    .message {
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
    .user-info {
      background: rgba(255,255,255,0.1);
      padding: 10px 15px;
      border-radius: 5px;
    }
    .permission-info {
      background: #d1ecf1;
      color: #0c5460;
      padding: 15px;
      border-radius: 5px;
      margin: 20px 0;
      border: 1px solid #bee5eb;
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
    .empty-state {
      text-align: center;
      padding: 40px;
      background: white;
      border-radius: 8px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }
  </style>
</head>
<body>
<div class="header">
  <div class="header-content">
    <h1>学生信息管理系统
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
  <% if (message != null) { %>
  <div class="message alert-success"><%= message %></div>
  <% } %>

  <% if (error != null) { %>
  <div class="message alert-danger"><%= error %></div>
  <% } %>

  <%-- 学生角色权限提示 --%>
  <% if (isStudent) { %>
  <div class="permission-info">
    <strong>权限说明：</strong> 您当前是学生角色，可以查看学生信息、上传文件和下载文件，但无法进行学生信息的添加、修改、删除操作。
  </div>
  <% } %>

  <h2>学生列表</h2>

  <% if (students.isEmpty()) { %>
  <div class="empty-state">
    <h2>📊 暂无学生信息</h2>
    <p>还没有添加任何学生信息</p>
    <% if (canManageStudents) { %>
    <a href="add_student.jsp" class="btn btn-success">点击添加学生</a>
    <% } %>
  </div>
  <% } else { %>
  <table>
    <thead>
    <tr>
      <th>学号</th>
      <th>姓名</th>
      <th>性别</th>
      <th>出生日期</th>
      <th>班级</th>
      <th>电话</th>
      <th>邮箱</th>
      <% if (canManageStudents) { %>
      <th>操作</th>
      <% } %>
    </tr>
    </thead>
    <tbody>
    <% for (Student student : students) { %>
    <tr>
      <td><%= student.getStudentId() %></td>
      <td><%= student.getName() %></td>
      <td><%= "Male".equals(student.getGender()) ? "男" : "女" %></td>
      <td><%= student.getBirthDate() != null ?
              new java.text.SimpleDateFormat("yyyy-MM-dd").format(student.getBirthDate()) : "" %></td>
      <td><%= student.getClassName() %></td>
      <td><%= student.getPhone() %></td>
      <td><%= student.getEmail() %></td>
      <% if (canManageStudents) { %>
      <td>
        <a href="edit_student.jsp?id=<%= student.getId() %>" class="btn btn-primary">编辑</a>
        <a href="deleteStudent?id=<%= student.getId() %>" class="btn btn-danger"
           onclick="return confirm('确定删除学生: <%= student.getName() %>?')">删除</a>
      </td>
      <% } %>
    </tr>
    <% } %>
    </tbody>
  </table>
  <% } %>
</div>
</body>
</html>