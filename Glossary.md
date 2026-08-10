# Method Glossary - UniPlanner

**Package:** `uniplanner`

---

# Data Layer (Flavia)

## DatabaseConnection.java

*DatabaseConnection now uses the Singleton pattern with lazy initialization. The JDBC driver is registered only once in the private constructor. The `synchronized` keyword ensures thread-safety in a web environment.*

| Method | Description | Returns |
|--------|-------------|---------|
| `getInstance()` | Returns the single instance of DatabaseConnection (Singleton pattern with lazy initialization). Thread-safe using `synchronized`. | `DatabaseConnection` |
| `getConnection()` | Establishes connection to HSQLDB. Now an instance method (called via `getInstance().getConnection()`). | `Connection` |
| `createTables()` | Creates `users` and `tasks` tables if they do not exist. Uses `getInstance()` to obtain the connection. | `void` |

---

### UserDao.java (NEW - DAO Pattern)

| Method | Parameters | Description | Returns |
|--------|------------|-------------|---------|
| `registerUser()` | `User user` | Inserts a new user into the database | `boolean` |
| `loginUser()` | `String username, String password` | Authenticates a user by username and password | `User` or `null` |
| `findByUsername()` | `String username` | Searches for a user by username | `User` or `null` |
| `findByEmail()` | `String email` | Searches for a user by email | `User` or `null` |

---

### TaskDao.java (NEW - DAO Pattern)

| Method | Parameters | Description | Returns |
|--------|------------|-------------|---------|
| `addTask()` | `Task task` | Inserts a new task into the database | `boolean` |
| `getTasksByUserId()` | `int userId` | Retrieves all tasks for a user (ordered by due date) | `List<Task>` |
| `updateTask()` | `Task task` | Updates an existing task | `boolean` |
| `deleteTask()` | `int taskId, int userId` | Deletes a task by its ID and userId (ensures ownership) | `boolean` |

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

### UserService.java (Refactored - JDBC removed)

| Method | Description | Change |
|--------|-------------|--------|
| `registerUser()` | Registers a new user | ✅ Now uses `UserDao` |
| `loginUser()` | Authenticates a user | ✅ Now uses `UserDao` |
| `findByUsername()` | Finds a user by username | ✅ Now uses `UserDao` |
| `findByEmail()` | Finds a user by email | ✅ Now uses `UserDao` |
| ~~`getNextId()`~~ | ~~Get next available ID~~ | ❌ Removed (moved to `UserDao`) |

---

### TaskService.java (Refactored - JDBC removed)

| Method | Description | Change |
|--------|-------------|--------|
| `addTask()` | Adds a new task | ✅ Now uses `TaskDao` |
| `getTasksByUserId()` | Gets all tasks for a user | ✅ Now uses `TaskDao` |
| `updateTask()` | Updates an existing task | ✅ Now uses `TaskDao` |
| `deleteTask()` | Deletes a task | ✅ Now uses `TaskDao` |
| ~~`getNextId()`~~ | ~~Get next available ID~~ | ❌ Removed (moved to `TaskDao`) |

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
| `contextInitialized()` | `ServletContextEvent event` | Runs when the app starts. Calls `DatabaseConnection.createTables()` so the tables exist. | `void` |
| `contextDestroyed()` | `ServletContextEvent event` | Runs when the app shuts down. Nothing needed here. | `void` |

---

## LoginServlet.java

| Method | Parameters | Description | Returns |
|--------|------------|-------------|---------|
| `doGet()` | `HttpServletRequest, HttpServletResponse` | Forwards to `login.jsp`. | `void` |
| `doPost()` | `HttpServletRequest, HttpServletResponse` | Gets the username and password and calls `UserService.loginUser()`. If it returns a user, saves it in the session and redirects to `/dashboard`. If not, shows the login page again with an error. | `void` |

---

## RegisterServlet.java

| Method | Parameters | Description | Returns |
|--------|------------|-------------|---------|
| `doGet()` | `HttpServletRequest, HttpServletResponse` | Forwards to `register.jsp`. | `void` |
| `doPost()` | `HttpServletRequest, HttpServletResponse` | Builds a `User` from the form and calls `UserService.registerUser()`. If it works, redirects to the login page with a success message. If not, shows the register page again with an error. | `void` |

---

## LogoutServlet.java

| Method | Parameters | Description | Returns |
|--------|------------|-------------|---------|
| `doGet()` | `HttpServletRequest, HttpServletResponse` | Invalidates the session and redirects to the login page. | `void` |

---

## DashboardServlet.java

| Method | Parameters | Description | Returns |
|--------|------------|-------------|---------|
| `doGet()` | `HttpServletRequest, HttpServletResponse` | Checks that a user is in the session, otherwise redirects to `/login`. Loads the user's tasks with `TaskService.getTasksByUserId()` and forwards to `dashboard.jsp`. | `void` |

---

## TaskServlet.java

| Method | Parameters | Description | Returns |
|--------|------------|-------------|---------|
| `doGet()` | `HttpServletRequest, HttpServletResponse` | Checks the user is logged in. Looks at the `action` parameter. If it is `add` it shows `addtask.jsp`. If it is `edit` it finds the task and shows `edittask.jsp`. Otherwise it redirects to `/dashboard`. | `void` |
| `doPost()` | `HttpServletRequest, HttpServletResponse` | Checks the user is logged in. Looks at the `action` parameter. `add` builds a `Task` and calls `TaskService.addTask()`. `edit` calls `TaskService.updateTask()`. `delete` calls `TaskService.deleteTask()`. `updateStatus` changes the status and saves it with `updateTask()`. After the action it redirects to `/dashboard`. | `void` |
