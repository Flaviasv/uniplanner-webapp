package uniplanner;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    // GET, shows the registration page
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }

    // POST, handles registration form submission
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String email    = request.getParameter("email");

        // Builds a User object (id=0, will be assigned by registerUser)
        User newUser = new User(0, username, password, email);

        UserService userService = new UserService();
        boolean success = userService.registerUser(newUser);

        if (success) {
            // Registration worked, will send to login page with a success message
            response.sendRedirect(request.getContextPath() + "/login.jsp?registered=true");
        } else {
            // Registration failed, will show error
            request.setAttribute("error", "Registration failed. Username or email may already be in use, or your input is invalid.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }
}
