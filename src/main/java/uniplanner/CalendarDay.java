package uniplanner;

import java.util.ArrayList;
import java.util.List;

//one day on the calendar that holds the tasks due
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
