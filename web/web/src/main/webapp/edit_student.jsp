<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="dao.StudentDAO" %>
<%@ page import="model.Student" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    String idParam = request.getParameter("id");
    Student student = null;
    if (idParam != null && !idParam.isEmpty()) {
        StudentDAO studentDAO = new StudentDAO();
        student = studentDAO.getStudentById(Integer.parseInt(idParam));
    }

    if (student == null) {
        response.sendRedirect("dashboard.jsp");
        return;
    }

    String birthDateStr = "";
    if (student.getBirthDate() != null) {
        birthDateStr = new SimpleDateFormat("yyyy-MM-dd").format(student.getBirthDate());
    }
%>
<html>
<head>
    <title>编辑学生</title>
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
    <h2>编辑学生信息</h2>

    <% if (request.getAttribute("error") != null) { %>
    <div class="error"><%= request.getAttribute("error") %></div>
    <% } %>

    <form action="updateStudent" method="post">
        <input type="hidden" name="id" value="<%= student.getId() %>">

        <div class="form-group">
            <label>学号:</label>
            <input type="text" name="studentId" value="<%= student.getStudentId() %>" required>
        </div>
        <div class="form-group">
            <label>姓名:</label>
            <input type="text" name="name" value="<%= student.getName() %>" required>
        </div>
        <div class="form-group">
            <label>性别:</label>
            <select name="gender" required>
                <option value="">请选择</option>
                <option value="Male" <%= "Male".equals(student.getGender()) ? "selected" : "" %>>男</option>
                <option value="Female" <%= "Female".equals(student.getGender()) ? "selected" : "" %>>女</option>
            </select>
        </div>
        <div class="form-group">
            <label>出生日期:</label>
            <input type="date" name="birthDate" value="<%= birthDateStr %>">
        </div>
        <div class="form-group">
            <label>班级:</label>
            <input type="text" name="className" value="<%= student.getClassName() != null ? student.getClassName() : "" %>">
        </div>
        <div class="form-group">
            <label>电话:</label>
            <input type="text" name="phone" value="<%= student.getPhone() != null ? student.getPhone() : "" %>">
        </div>
        <div class="form-group">
            <label>邮箱:</label>
            <input type="email" name="email" value="<%= student.getEmail() != null ? student.getEmail() : "" %>">
        </div>
        <div class="form-group">
            <input type="submit" value="更新信息" class="btn btn-primary">
            <a href="dashboard.jsp" class="btn btn-secondary">返回</a>
        </div>
    </form>
</div>
</body>
</html>