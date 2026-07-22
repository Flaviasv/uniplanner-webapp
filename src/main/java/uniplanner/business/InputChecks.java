package uniplanner.business;

public class InputChecks {
	
	private InputChecks() {}
	
	//moved from UserValidator because it gets used it 4 classes, cleaner this way.
	public static boolean isBlank(String input) {
		return input == null || input.trim().isEmpty();
	}


}
