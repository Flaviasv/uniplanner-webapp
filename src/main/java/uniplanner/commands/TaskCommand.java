package uniplanner.commands;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import uniplanner.TaskService;
import uniplanner.User;

public interface TaskCommand {
	void execute(HttpServletRequest request, HttpServletResponse response, User user, TaskService service)
			throws ServletException, IOException;
}
