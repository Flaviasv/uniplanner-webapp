package uniplanner.commands;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import uniplanner.Task;
import uniplanner.TaskService;
import uniplanner.User;

public class UpdateStatusCommand implements TaskCommand {

	@Override
	public void execute(HttpServletRequest request, HttpServletResponse response, User user, TaskService service)
			throws ServletException, IOException {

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
	}
}