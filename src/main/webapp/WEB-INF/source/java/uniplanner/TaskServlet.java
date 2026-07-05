package uniplanner;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/tasks")
public class TaskServlet extends HttpServlet {

    // GET, shows dashboard, or shows the add/edit task form
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Makes sure the user is logged in
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");

        if ("edit".equals(action)) {
            // Show the edit form pre fillled with the task's current data
            int taskId = Integer.parseInt(request.getParameter("id"));
            User user = (User) session.getAttribute("user");
            TaskService taskService = new TaskService();
            List<Task> tasks = taskService.getTasksByUserId(user.getId());

            // Find the specific task to edit
            Task taskToEdit = null;
            for (Task t : tasks) {
                if (t.getId() == taskId) {
                    taskToEdit = t;
                    break;
                }
            }

            if (taskToEdit != null) {
                request.setAttribute("task", taskToEdit);
                request.getRequestDispatcher("/edittask.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/dashboard");
            }

        } else if ("add".equals(action)) {
            // Show the blank add task form
            request.getRequestDispatcher("/addtask.jsp").forward(request, response);

        } else {
            // Default, go to dashboard
            response.sendRedirect(request.getContextPath() + "/dashboard");
        }
    }

    // POST, handles add, edit, deletes actions from forms
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Make sure the user is logged in
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("user");
        String action = request.getParameter("action");
        TaskService taskService = new TaskService();

        if ("add".equals(action)) {
            // Add Task
            String title    = request.getParameter("title");
            String dueDateStr = request.getParameter("dueDate");
            String priority = request.getParameter("priority");
            String status   = request.getParameter("status");
            String course   = request.getParameter("course");

            LocalDate dueDate = LocalDate.parse(dueDateStr);
            Task newTask = new Task(0, title, dueDate, priority, status, course, user.getId());

            boolean success = taskService.addTask(newTask);
            if (!success) {
                request.setAttribute("error", "Could not add task. Please check all fields and try again.");
                request.getRequestDispatcher("/addtask.jsp").forward(request, response);
                return;
            }

        } else if ("edit".equals(action)) {
            // Edit Task
            int taskId      = Integer.parseInt(request.getParameter("id"));
            String title    = request.getParameter("title");
            String dueDateStr = request.getParameter("dueDate");
            String priority = request.getParameter("priority");
            String status   = request.getParameter("status");
            String course   = request.getParameter("course");

            LocalDate dueDate = LocalDate.parse(dueDateStr);
            Task updatedTask = new Task(taskId, title, dueDate, priority, status, course, user.getId());

            taskService.updateTask(updatedTask);

        } else if ("delete".equals(action)) {
            // Delete Task, requires both taskId and userId for security
            int taskId = Integer.parseInt(request.getParameter("id"));
            taskService.deleteTask(taskId, user.getId());

        } else if ("updateStatus".equals(action)) {
            // quick status update (from Kanban drag or button)
            int taskId    = Integer.parseInt(request.getParameter("id"));
            String newStatus = request.getParameter("status");

            // Getting the existing task so we can update just the status
            List<Task> tasks = taskService.getTasksByUserId(user.getId());
            for (Task t : tasks) {
                if (t.getId() == taskId) {
                    t.setStatus(newStatus);
                    taskService.updateTask(t);
                    break;
                }
            }
        }

        // After any action it will go back to the dashboard
        response.sendRedirect(request.getContextPath() + "/dashboard");
    }
}
