package uniplanner;

import java.util.ArrayList;
import java.util.List;

// holds the info for a single day in the calendar view.
// I moved this logic out of dashboard.jsp so its not doing it there.
public class CalendarDay {

    private int dayNumber;
    private boolean today;
    private List<Task> tasksDue;

    public CalendarDay(int dayNumber, boolean today) {
        this.dayNumber = dayNumber;
        this.today = today;
        this.tasksDue = new ArrayList<>();
    }

    public void addTask(Task task) {
        tasksDue.add(task);
    }

    public int getDayNumber() {
        return dayNumber;
    }

    public boolean isToday() {
        return today;
    }

    public List<Task> getTasksDue() {
        return tasksDue;
    }
}
