package uniplanner.commands;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import uniplanner.TaskService;
import uniplanner.User;


public class DeleteTaskCommand implements TaskCommand {

	@Override
	public void execute(HttpServletRequest request, HttpServletResponse response, User user, TaskService service)
			throws ServletException, IOException {

		int id = Integer.parseInt(request.getParameter("id"));
		service.deleteTask(id, user.getId());
		response.sendRedirect(request.getContextPath() + "/dashboard");
	}
}
