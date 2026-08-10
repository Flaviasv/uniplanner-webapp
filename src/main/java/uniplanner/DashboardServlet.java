package uniplanner;

import java.io.IOException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    public void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        TaskService service = new TaskService();
        List<Task> taskList = service.getTasksByUserId(user.getId());

        // Splitting the tasks by status used to happen in dashboard.jsp
        //It was looping through tasks 3 times there and now dashboard.jsp just gets the lists already sorted
        List<Task> todoTasks = new ArrayList<>();
        List<Task> inProgressTasks = new ArrayList<>();
        List<Task> completedTasks = new ArrayList<>();
        for (Task t : taskList) {
            if (t.getStatus().equals("To Do")) {
                todoTasks.add(t);
            } else if (t.getStatus().equals("In Progress")) {
                inProgressTasks.add(t);
            } else if (t.getStatus().equals("Completed")) {
                completedTasks.add(t);
            }
        }

        List<CalendarDay> calendarDays = buildCalendar(taskList);
        LocalDate today = LocalDate.now();

        request.setAttribute("tasks", taskList);
        request.setAttribute("todoTasks", todoTasks);
        request.setAttribute("inProgressTasks", inProgressTasks);
        request.setAttribute("completedTasks", completedTasks);
        request.setAttribute("calendarDays", calendarDays);
        request.setAttribute("calendarMonth", today.getMonth() + " " + today.getYear());

        request.getRequestDispatcher("/dashboard.jsp").forward(request, response);
    }

    // Calendar building logic that used to be in dashboard.jsp as a big scriptlet
    // moved it here since it made more sense in the servlet than in the view
    private List<CalendarDay> buildCalendar(List<Task> taskList) {
        List<CalendarDay> days = new ArrayList<>();

        LocalDate today = LocalDate.now();
        LocalDate firstOfMonth = today.withDayOfMonth(1);
        int daysInMonth = today.lengthOfMonth();
        int startDay = firstOfMonth.getDayOfWeek().getValue() % 7;

        //placeholders for the days that are before the 1st of the month
        for (int i = 0; i < startDay; i++) {
            days.add(null);
        }

        for (int day = 1; day <= daysInMonth; day++) {
            LocalDate cellDate = firstOfMonth.withDayOfMonth(day);
            CalendarDay calDay = new CalendarDay(day, cellDate.equals(today));

            for (Task t : taskList) {
                if (t.getDueDate() != null && t.getDueDate().equals(cellDate)) {
                    calDay.addTask(t);
                }
            }
            days.add(calDay);
        }

        return days;
    }
}