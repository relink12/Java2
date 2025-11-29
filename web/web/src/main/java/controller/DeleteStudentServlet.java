package controller;

import dao.StudentDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/deleteStudent")
public class DeleteStudentServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int studentId = Integer.parseInt(request.getParameter("id"));
            StudentDAO studentDAO = new StudentDAO();
            boolean success = studentDAO.deleteStudent(studentId);

            if (success) {
                request.getSession().setAttribute("message", "学生删除成功");
            } else {
                request.getSession().setAttribute("error", "删除学生失败");
            }
        } catch (NumberFormatException e) {
            request.getSession().setAttribute("error", "无效的学生ID");
        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("error", "系统错误: " + e.getMessage());
        }

        response.sendRedirect("dashboard.jsp");
    }
}