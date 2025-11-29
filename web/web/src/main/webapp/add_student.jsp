<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>添加学生</title>
  <style>
    body { font-family: Arial, sans-serif; margin: 20px; background: #f5f5f5; }
    .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
    h2 { color: #333; margin-bottom: 20px; border-bottom: 2px solid #007bff; padding-bottom: 10px; }
    .form-group { margin-bottom: 20px; }
    label { display: block; margin-bottom: 5px; color: #555; font-weight: bold; }
    input, select {
      width: 100%;
      padding: 10px;
      border: 1px solid #ddd;
      border-radius: 4px;
      box-sizing: border-box;
      font-size: 16px;
    }
    .btn {
      padding: 12px 20px;
      text-decoration: none;
      border-radius: 4px;
      border: none;
      cursor: pointer;
      font-size: 16px;
      margin-right: 10px;
    }
    .btn-primary { background: #007bff; color: white; }
    .btn-secondary { background: #6c757d; color: white; }
    .error { color: #d9534f; background: #f8d7da; padding: 10px; border-radius: 4px; margin-bottom: 15px; border: 1px solid #f5c6cb; }
  </style>
</head>
<body>
<div class="container">
  <h2>添加新学生</h2>

  <% if (request.getAttribute("error") != null) { %>
  <div class="error"><%= request.getAttribute("error") %></div>
  <% } %>

  <form action="addStudent" method="post">
    <div class="form-group">
      <label>学号:</label>
      <input type="text" name="studentId" required placeholder="例如: S2024001">
    </div>
    <div class="form-group">
      <label>姓名:</label>
      <input type="text" name="name" required placeholder="请输入学生姓名">
    </div>
    <div class="form-group">
      <label>性别:</label>
      <select name="gender" required>
        <option value="">请选择</option>
        <option value="Male">男</option>
        <option value="Female">女</option>
      </select>
    </div>
    <div class="form-group">
      <label>出生日期:</label>
      <input type="date" name="birthDate">
    </div>
    <div class="form-group">
      <label>班级:</label>
      <input type="text" name="className" placeholder="例如: 计算机1班">
    </div>
    <div class="form-group">
      <label>电话:</label>
      <input type="text" name="phone" placeholder="请输入手机号码">
    </div>
    <div class="form-group">
      <label>邮箱:</label>
      <input type="email" name="email" placeholder="请输入邮箱地址">
    </div>
    <div class="form-group">
      <input type="submit" value="添加学生" class="btn btn-primary">
      <a href="dashboard.jsp" class="btn btn-secondary">返回</a>
    </div>
  </form>
</div>
</body>
</html>