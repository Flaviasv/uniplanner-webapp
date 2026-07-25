package uniplanner.commands;

import java.io.IOException;
import java.time.LocalDate;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import uniplanner.Task;
import uniplanner.TaskService;
import uniplanner.User;

public class AddTaskCommand implements TaskCommand {

	@Override
	public void execute(HttpServletRequest request, HttpServletResponse response, User user, TaskService service)
			throws ServletException, IOException {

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
	}
}
 