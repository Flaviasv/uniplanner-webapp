package uniplanner.business;
import uniplanner.User;

public class UserValidator implements Validator<User>{
	
	
	//main validation method for users
	//all the code was directly moved from UserService and then edited to purpose
		
		@Override
		public boolean validate(User user) {
			if (user == null) {
				return false;
			}
			if (InputChecks.isBlank(user.getUsername())) {
				return false;
			}
			if (InputChecks.isBlank(user.getPassword())) {
				return false;
			}
			if(!isValidEmail(user.getEmail())) {
				return false;
			}
			return true;
		}
		
		//some helper validation methods, made them private now
		private boolean isValidEmail(String email) {
			if(InputChecks.isBlank(email)) {
				return false;
			}
			//checks for format blank @ blank. blank with at least 2 letters in the domain 
			return email.matches("^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$");
					
		}
		
}
