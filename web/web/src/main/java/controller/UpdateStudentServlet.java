package controller;

import dao.StudentDAO;
import model.Student;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.text.SimpleDateFormat;

@WebServlet("/updateStudent")
public class UpdateStudentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            Student student = new Student();
            student.setId(Integer.parseInt(request.getParameter("id")));
            student.setStudentId(request.getParameter("studentId"));
            student.setName(request.getParameter("name"));
            student.setGender(request.getParameter("gender"));

            // 处理日期
            String birthDateStr = request.getParameter("birthDate");
            if (birthDateStr != null && !birthDateStr.isEmpty()) {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                student.setBirthDate(sdf.parse(birthDateStr));
            }

            student.setClassName(request.getParameter("className"));
            student.setPhone(request.getParameter("phone"));
            student.setEmail(request.getParameter("email"));

            StudentDAO studentDAO = new StudentDAO();
            boolean success = studentDAO.updateStudent(student);

            if (success) {
                request.getSession().setAttribute("message", "学生信息更新成功");
            } else {
                request.getSession().setAttribute("error", "更新学生信息失败");
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("error", "系统错误: " + e.getMessage());
        }

        response.sendRedirect("dashboard.jsp");
    }
}