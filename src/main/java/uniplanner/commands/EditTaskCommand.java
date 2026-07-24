package uniplanner.commands;

import java.io.IOException;
import java.time.LocalDate;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import uniplanner.Task;
import uniplanner.TaskService;
import uniplanner.User;

public class EditTaskCommand implements TaskCommand {

	@Override
	public void execute(HttpServletRequest request, HttpServletResponse response, User user, TaskService service)
			throws ServletException, IOException {

		int id = Integer.parseInt(request.getParameter("id"));
		String title = request.getParameter("title");
		String course = request.getParameter("course");
		String priority = request.getParameter("priority");
		String status = request.getParameter("status");
		LocalDate dueDate = LocalDate.parse(request.getParameter("dueDate"));

		Task task = new Task(id, title, dueDate, priority, status, course, user.getId());
		service.updateTask(task);
		response.sendRedirect(request.getContextPath() + "/dashboard");
	}
}
 