package uniplanner;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import uniplanner.commands.AddTaskCommand;
import uniplanner.commands.DeleteTaskCommand;
import uniplanner.commands.EditTaskCommand;
import uniplanner.commands.TaskCommand;
import uniplanner.commands.UpdateStatusCommand;

@WebServlet("/tasks")
public class TaskServlet extends HttpServlet {

// command pattern
	private final Map<String, TaskCommand> commands = new HashMap<>();

	@Override
	public void init() {
		commands.put("add", new AddTaskCommand());
		commands.put("edit", new EditTaskCommand());
		commands.put("delete", new DeleteTaskCommand());
		commands.put("updateStatus", new UpdateStatusCommand());
	}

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

		TaskCommand command = commands.get(action);
		if (command == null) {
			response.sendRedirect(request.getContextPath() + "/dashboard");
			return;
		}

		// running this on a new thread so logging doesnt block the request
		final String logAction = action;
		final String logUser = user.getUsername();
		new Thread(() -> {
			System.out.println("[audit log] user '" + logUser + "' did action '" + logAction + "'");
		}).start();

		command.execute(request, response, user, service);
	}
}
