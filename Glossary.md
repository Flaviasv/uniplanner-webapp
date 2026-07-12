# Method Glossary - UniPlanner

**Package:** `uniplanner`

---

# Data Layer (Flavia)

## DatabaseConnection.java

| Method | Description | Returns |
|--------|-------------|---------|
| `getConnection()` | Establishes connection to HSQLDB | `Connection` |
| `createTables()` | Creates `users` and `tasks` tables if they do not exist | `void` |

---

## User.java (Model)

### Fields

| Field | Type | Description |
|-------|------|-------------|
| `id` | `int` | Unique user ID |
| `username` | `String` | User's login username |
| `password` | `String` | User's password |
| `email` | `String` | User's email address |

### Constructor

| Constructor | Parameters | Description |
|-------------|------------|-------------|
| `User()` | `id, username, password, email` | Creates a new User object |

### Getters and Setters

| Method | Return Type | Description |
|--------|-------------|-------------|
| `getId()` | `int` | Returns user ID |
| `setId()` | `void` | Sets user ID |
| `getUsername()` | `String` | Returns username |
| `setUsername()` | `void` | Sets username |
| `getPassword()` | `String` | Returns password |
| `setPassword()` | `void` | Sets password |
| `getEmail()` | `String` | Returns email |
| `setEmail()` | `void` | Sets email |

---

## Task.java (Model)

### Fields

| Field | Type | Description |
|-------|------|-------------|
| `id` | `int` | Unique task ID |
| `title` | `String` | Task title |
| `dueDate` | `LocalDate` | Due date of the task |
| `priority` | `String` | High, Medium, or Low |
| `status` | `String` | To Do, In Progress, or Completed |
| `course` | `String` | Course name |
| `userId` | `int` | ID of the user who owns the task |

### Constructor

| Constructor | Parameters | Description |
|-------------|------------|-------------|
| `Task()` | `id, title, dueDate, priority, status, course, userId` | Creates a new Task object |

### Getters and Setters

| Method | Return Type | Description |
|--------|-------------|-------------|
| `getId()` | `int` | Returns task ID |
| `setId()` | `void` | Sets task ID |
| `getTitle()` | `String` | Returns task title |
| `setTitle()` | `void` | Sets task title |
| `getDueDate()` | `LocalDate` | Returns due date |
| `setDueDate()` | `void` | Sets due date |
| `getPriority()` | `String` | Returns priority |
| `setPriority()` | `void` | Sets priority |
| `getStatus()` | `String` | Returns status |
| `setStatus()` | `void` | Sets status |
| `getCourse()` | `String` | Returns course name |
| `setCourse()` | `void` | Sets course name |
| `getUserId()` | `int` | Returns user ID |
| `setUserId()` | `void` | Sets user ID |

---

## UserService.java

| Method | Parameters | Description | Returns |
|--------|------------|-------------|---------|
| `registerUser()` | `User user` | Inserts a new user into the database | `boolean` |
| `loginUser()` | `String username, String password` | Authenticates a user | `User` or `null` |
| `findByUsername()` | `String username` | Searches for a user by username | `User` or `null` |

---

## TaskService.java

| Method | Parameters | Description | Returns |
|--------|------------|-------------|---------|
| `addTask()` | `Task task` | Inserts a new task into the database | `boolean` |
| `getTasksByUserId()` | `int userId` | Retrieves all tasks for a user (ordered by due date) | `List<Task>` |
| `updateTask()` | `Task task` | Updates an existing task | `boolean` |
| `deleteTask()` | `int taskId` | Deletes a task by its ID | `boolean` |

---

# Business Logic Layer (Tom)

| Method | Parameters | Description | Returns |
|---|---|---|---|
| `findByEmail()` | `String email` | Searches for an existing user by email. Used to prevent duplicate email registration. | `User` or `null` |
| `hashPassword()` | `String password` | Converts a plaintext password into a SHA-256 hashed password before storage or comparison. | `String` |
| `isBlank()` | `String value` | Checks whether a submitted text field is null or empty after trimming whitespace. Used during validation. | `boolean` |
| `validateUser()` | `User user` | Validates user registration data before the account is saved. Checks that required fields are present and that the user data follows expected rules. | `boolean` |

---

## TaskService.java

| Method | Parameters | Description | Returns |
|---|---|---|---|
| `validateTask()` | `Task task` | Checks that a task has valid required fields before it can be added or updated. | `boolean` |
| `isValidPriority()` | `String priority` | Confirms that the task priority is limited to `High`, `Medium`, or `Low`. | `boolean` |
| `isValidStatus()` | `String status` | Confirms that the task status is limited to `To Do`, `In Progress`, or `Completed`. | `boolean` |
---

# Presentation Layer (Hassan)

## AppStartupListener.java

| Method | Parameters | Description | Returns |
|--------|------------|-------------|---------|
| `contextInitialized()` | `ServletContextEvent sce` | Runs on server startup; calls `DatabaseConnection.createTables()` to ensure `users`/`tasks` tables exist | `void` |
| `contextDestroyed()` | `ServletContextEvent sce` | Runs on server shutdown; logs shutdown message | `void` |

---

## LoginServlet.java

| Method | Parameters | Description | Returns |
|--------|------------|-------------|---------|
| `doGet()` | `HttpServletRequest, HttpServletResponse` | Forwards to `login.jsp` | `void` |
| `doPost()` | `HttpServletRequest, HttpServletResponse` | Authenticates via `UserService.loginUser()`; on success stores `User` in session and redirects to `/dashboard`, on failure re-shows login with an error | `void` |

---

## RegisterServlet.java

| Method | Parameters | Description | Returns |
|--------|------------|-------------|---------|
| `doGet()` | `HttpServletRequest, HttpServletResponse` | Forwards to `register.jsp` | `void` |
| `doPost()` | `HttpServletRequest, HttpServletResponse` | Creates a new `User` via `UserService.registerUser()`; redirects to `/login` with a success message, or re-shows the form with an error | `void` |

---

## LogoutServlet.java

| Method | Parameters | Description | Returns |
|--------|------------|-------------|---------|
| `doGet()` | `HttpServletRequest, HttpServletResponse` | Invalidates the session and redirects to `/login` | `void` |

---

## DashboardServlet.java

| Method | Parameters | Description | Returns |
|--------|------------|-------------|---------|
| `doGet()` | `HttpServletRequest, HttpServletResponse` | Verifies the user is logged in (redirects to `/login` if not); loads the user's tasks via `TaskService.getTasksByUserId()`; forwards to `dashboard.jsp` for calendar + Kanban rendering | `void` |

---

## TaskServlet.java

| Method | Parameters | Description | Returns |
|--------|------------|-------------|---------|
| `doGet()` | `HttpServletRequest, HttpServletResponse` | Routes by `action` param: `edit` → loads the task and forwards to `edittask.jsp`; `add` → forwards to blank `addtask.jsp`; otherwise redirects to `/dashboard` | `void` |
| `doPost()` | `HttpServletRequest, HttpServletResponse` | Routes by `action` param: `add` → builds a `Task` and calls `TaskService.addTask()`; `edit` → calls `TaskService.updateTask()`; `delete` → calls `TaskService.deleteTask(taskId, userId)`; `updateStatus` → quick status change for Kanban buttons, also via `updateTask()` | `void` |