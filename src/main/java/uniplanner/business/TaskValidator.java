package uniplanner.business;

import uniplanner.Task;

public class TaskValidator implements Validator<Task>{


	
	//code moved in from TaskService 
	//Validation method
		@Override
		public boolean validate(Task task) {
			if (task == null) {
				return false;
			}
			if (InputChecks.isBlank(task.getTitle())) {
				return false;
			}
			if (task.getDueDate() == null) {
				return false;
			}
			if (InputChecks.isBlank(task.getCourse())) {
				return false;
			}
			if (task.getUserId() <= 0) {
				return false;
			}
			if(!isValidPriority(task.getPriority())) {
				return false;
			}
			if(!isValidStatus(task.getStatus()))
			{return false;
			}
			return true;
		}
		
		// priority validation helper method
		private boolean isValidPriority(String priority) {
			return priority != null && (priority.equals("High") || priority.equals("Medium") || priority.equals("Low"));}
		
		//another for status validation
		private boolean isValidStatus(String status) {
			return status != null && (status.equals("To Do") || status.equals("In Progress") || status.equals("Completed") );
					
		}
	
	
}
