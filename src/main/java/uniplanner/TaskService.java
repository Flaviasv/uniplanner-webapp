package uniplanner;

import java.util.ArrayList;
import java.util.List;

import uniplanner.business.TaskValidator;
import uniplanner.business.Validator;

public class TaskService {
    
    //handles the business logic externally
    private final Validator<Task> validator;
    
    private final TaskDao taskDao = new TaskDao();
    
    public TaskService() {
        this(new TaskValidator());
    }
    
    public TaskService(Validator<Task> validator) {
        this.validator = validator;
    }
    
    // Add a new task
    public boolean addTask(Task task) {
        // Validate task using external validator
        if (!validator.validate(task)) {
            System.out.println("Task validation failed, task was not added");
            return false;
        }
        // Delegate database operation to TaskDao
        return taskDao.addTask(task);
    }
    
    // Get all tasks for a user
    public List<Task> getTasksByUserId(int userId) {
        // Check for valid user ID
        if (userId <= 0) {
            System.out.println("User ID invalid, no tasks were loaded");
            return new ArrayList<>();
        }
        // Delegate database operation to TaskDao
        return taskDao.getTasksByUserId(userId);
    }
    
    // Update a task
    public boolean updateTask(Task task) {
        // Validate task
        if (!validator.validate(task)) {
            System.out.println("Task validation failed, task was not updated");
            return false;
        }
        // Check if task exists
        if (task.getId() <= 0) {
            System.out.println("Task must already exist to be updated, no matching task found");
            return false;
        }
        // Delegate database operation to TaskDao
        return taskDao.updateTask(task);
    }
    
    // Delete a task
    public boolean deleteTask(int taskId, int userId) {
        // Validate task ID
        if (taskId <= 0) {
            System.out.println("Task ID is invalid, task was not deleted");
            return false;
        }
        // Validate user ID
        if (userId <= 0) {
            System.out.println("Invalid user ID, task was not deleted");
            return false;
        }
        // Delegate database operation to TaskDao
        return taskDao.deleteTask(taskId, userId);
    }
}