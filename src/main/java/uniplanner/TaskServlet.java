package uniplanner;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/tasks")
public class TaskServlet extends HttpServlet {

    public void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");
        TaskService service = new TaskService();

        if (action != null && action.equals("add")) {
            request.getRequestDispatcher("/addtask.jsp").forward(request, response);
        } else if (action != null && action.equals("edit")) {
            int id = Integer.parseInt(request.getParameter("id"));
            List<Task> taskList = service.getTasksByUserId(user.getId());

            Task found = null;
            for (Task t : taskList) {
                if (t.getId() == id) {
                    found = t;
                }
            }

            if (found == null) {
                response.sendRedirect(request.getContextPath() + "/dashboard");
            } else {
                request.setAttribute("task", found);
                request.getRequestDispatcher("/edittask.jsp").forward(request, response);
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/dashboard");
        }
    }

    public void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");
        TaskService service = new TaskService();

        if (action.equals("add")) {
            String title = request.getParameter("title");
            String course = request.getParameter("course");
            String priority = request.getParameter("priority");
            String status = request.getParameter("status");
            LocalDate dueDate = LocalDate.parse(request.getParameter("dueDate"));

            Task task = new Task(0, title, dueDate, priority, status, course, user.getId());
            boolean added = service.addTask(task);

            if (!added) {
                request.setAttribute("error", "Could not add task, invalid fields");
                request.getRequestDispatcher("/addtask.jsp").forward(request, response);
                return;
            }
            response.sendRedirect(request.getContextPath() + "/dashboard");

        } else if (action.equals("edit")) {
            int id = Integer.parseInt(request.getParameter("id"));
            String title = request.getParameter("title");
            String course = request.getParameter("course");
            String priority = request.getParameter("priority");
            String status = request.getParameter("status");
            LocalDate dueDate = LocalDate.parse(request.getParameter("dueDate"));

            Task task = new Task(id, title, dueDate, priority, status, course, user.getId());
            service.updateTask(task);
            response.sendRedirect(request.getContextPath() + "/dashboard");

        } else if (action.equals("delete")) {
            int id = Integer.parseInt(request.getParameter("id"));
            service.deleteTask(id, user.getId());
            response.sendRedirect(request.getContextPath() + "/dashboard");

        } else if (action.equals("updateStatus")) {
            int id = Integer.parseInt(request.getParameter("id"));
            String status = request.getParameter("status");

            List<Task> taskList = service.getTasksByUserId(user.getId());
            for (Task t : taskList) {
                if (t.getId() == id) {
                    t.setStatus(status);
                    service.updateTask(t);
                }
            }
            response.sendRedirect(request.getContextPath() + "/dashboard");

        } else {
            response.sendRedirect(request.getContextPath() + "/dashboard");
        }
    }
}
