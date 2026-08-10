package uniplanner;

//bringing the business logic back in
import uniplanner.business.UserValidator;
import uniplanner.business.Validator;
import uniplanner.business.InputChecks;
import uniplanner.business.PasswordHasher;

public class UserService {
	
	//handles the business logic externally
	private final Validator<User> validator;
	
	private final UserDao userDao = new UserDao();
	
	//handles password hashing externally
	private final PasswordHasher passwordHasher = new PasswordHasher();
	
	public UserService() {
		this(new UserValidator());
	}
	
	public UserService(Validator<User> validator) {
		this.validator=validator;
	}
	
	// Find user by email
	public User findByEmail(String email) {
		if (InputChecks.isBlank(email)) {
			return null;
		}
		return userDao.findByEmail(email);
	}
	
	// Register a new user
	public boolean registerUser(User user) {
	    if (!validator.validate(user)) {
	        System.out.println("User validation failed, user not registered");
	        return false;
	    }
	    if (findByUsername(user.getUsername()) != null) {
	        System.out.println("Username already exists, user not registered");
	        return false;
	    }
	    if (findByEmail(user.getEmail()) != null) {
	        System.out.println("Email already exists, user not registered");
	        return false;
	    }
	    
	    // Hash the password before saving
	    user.setPassword(passwordHasher.hashPassword(user.getPassword()));
	    return userDao.registerUser(user);
	}
	
	// Login - authenticate user
	public User loginUser(String username, String password) {
		if (InputChecks.isBlank(username) || InputChecks.isBlank(password)) {
			System.out.println("Username and password required for login");
			return null;
		}
		String hashedPassword = passwordHasher.hashPassword(password);
		return userDao.loginUser(username, hashedPassword);
	}
	
	// Find user by username
	public User findByUsername(String username) {
		if (InputChecks.isBlank(username)) {
			return null;
		}
		return userDao.findByUsername(username);
	}
}