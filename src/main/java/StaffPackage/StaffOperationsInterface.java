package StaffPackage;

import java.util.List;

public interface StaffOperationsInterface {
    boolean insertData(String name, String role, String assignedTask, String email, String contactNumber, String availability);
    List<StaffModel> getById(String id);
    List<StaffModel> getAllStaff();
    boolean updateData(String staffId, String name, String role, String assignedTask, String email, String contactNumber, String availability);
    boolean deleteData(String staffId);
}
