package uniplanner;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

//bringing the business logic back in
import uniplanner.business.UserValidator;
import uniplanner.business.Validator;
import uniplanner.business.InputChecks;
import uniplanner.business.PasswordHasher;

public class UserService {
	
	
	//handles the business logic externally
	private final Validator<User> validator;
	public UserService() {
		this(new UserValidator());
	}
	
	public UserService(Validator<User> validator) {
		this.validator=validator;
	}
	//handles password hashing externally
	private final PasswordHasher passwordHasher = new PasswordHasher();
	
	
	public User findByEmail(String email) {
		if(InputChecks.isBlank(email)) {
			return null;
		}
		String sql = "SELECT * FROM users WHERE email = ?";
		// Using DatabaseConnection.getInstance().getConnection() to make sure connection is a singleton
		try (Connection conn = DatabaseConnection.getInstance().getConnection();
		     PreparedStatement pstmt = conn.prepareStatement(sql)){
			pstmt.setString(1, email);
			ResultSet rs = pstmt.executeQuery();
			if(rs.next()) {
				return new User(rs.getInt("id"),rs.getString("username"),rs.getString("password"),rs.getString("email"));
			}
		} catch(SQLException e) {
			System.out.println("Error finding user by email: " + e.getMessage());
		}
		return null;
	}
			
	
    
    // Register a new user
    public boolean registerUser(User user) {
    	
    	//checks fields are all valid, now uses external class
    	if(!validator.validate(user)) {
    		System.out.println("User validation failed, user not registered");
    		return false;
    	}
    	//ensures no duplicate users are created
    	if (findByUsername(user.getUsername()) != null) {
    		System.out.println("Username already exists, user not registered");
    		return false;
    	}
    	if (findByEmail(user.getEmail()) != null) {
    		System.out.println("Email already exists, user not registered");
    		return false;
    	}
        String sql = "INSERT INTO users (id, username, password, email) VALUES (?, ?, ?, ?)";
        // Using DatabaseConnection.getInstance().getConnection() to make sure connection is a singleton
        try (Connection conn = DatabaseConnection.getInstance().getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            int nextId = getNextId();
            pstmt.setInt(1, nextId);
            pstmt.setString(2, user.getUsername());
            pstmt.setString(3, passwordHasher.hashPassword(user.getPassword()));
            pstmt.setString(4, user.getEmail());
            pstmt.executeUpdate();
            
            user.setId(nextId);
            return true;
            
        } catch (SQLException e) {
            System.out.println("Error registering user: " + e.getMessage());
            return false;
        }
    }
    
    // Login - find user by username and password
    public User loginUser(String username, String password) {
    	
    	if(InputChecks.isBlank(username)||InputChecks.isBlank(password)) {
    		System.out.println("Username and password required for login");
    		return null;
    	}
    	
    	String hashedPassword = passwordHasher.hashPassword(password);
    	
        String sql = "SELECT * FROM users WHERE username = ? AND password = ?";
        // Using DatabaseConnection.getInstance().getConnection() to make sure connection is a singleton
        try (Connection conn = DatabaseConnection.getInstance().getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, username);
            pstmt.setString(2, hashedPassword);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return new User(
                    rs.getInt("id"),
                    rs.getString("username"),
                    rs.getString("password"),
                    rs.getString("email")
                );
            }
        } catch (SQLException e) {
            System.out.println("Error logging in: " + e.getMessage());
        }
        return null;
    }
    
    // Find user by username
    public User findByUsername(String username) {
        String sql = "SELECT * FROM users WHERE username = ?";
        // Using DatabaseConnection.getInstance().getConnection() to make sure connection is a singleton
        try (Connection conn = DatabaseConnection.getInstance().getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, username);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return new User(
                    rs.getInt("id"),
                    rs.getString("username"),
                    rs.getString("password"),
                    rs.getString("email")
                );
            }
        } catch (SQLException e) {
            System.out.println("Error finding user: " + e.getMessage());
        }
        return null;
    }
    
    // Get next available ID
    private int getNextId() {
        String sql = "SELECT COALESCE(MAX(id), 0) + 1 FROM users";
        // Using DatabaseConnection.getInstance().getConnection() to make sure connection is a singleton
        try (Connection conn = DatabaseConnection.getInstance().getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            System.out.println("Error getting next ID: " + e.getMessage());
        }
        return 1;
    }
}