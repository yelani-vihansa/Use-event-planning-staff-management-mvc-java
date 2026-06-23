package StaffPackage;

public class StaffModel {
	private int staffId;
	private String name;
	private String role;
	private String assignedTask;
	private String email;
	private String contactNumber ;
	private String availability;
	
	public StaffModel(int staffId, String name, String role, String assignedTask, String email, String contactNumber,
			String availability) {
		super();
		this.staffId = staffId;
		this.name = name;
		this.role = role;
		this.assignedTask = assignedTask;
		this.email = email;
		this.contactNumber = contactNumber;
		this.availability = availability;
	}

	public int getStaffId() {
		return staffId;
	}

	public void setStaffId(int staffId) {
		this.staffId = staffId;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getRole() {
		return role;
	}

	public void setRole(String role) {
		this.role = role;
	}

	public String getAssignedTask() {
		return assignedTask;
	}

	public void setAssignedTask(String assignedTask) {
		this.assignedTask = assignedTask;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getContactNumber() {
		return contactNumber;
	}

	public void setContactNumber(String contactNumber) {
		this.contactNumber = contactNumber;
	}

	public String getAvailability() {
		return availability;
	}

	public void setAvailability(String availability) {
		this.availability = availability;
	}
	
	
	
	
	
	
	
	

}
