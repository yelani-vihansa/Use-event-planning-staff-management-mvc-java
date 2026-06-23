package StaffPackage;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import java.sql.PreparedStatement;


public class StaffControl {
	
	//Database Connection Creation
	private static boolean isSuccess;
	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;
	
	//inserting function
	public static boolean insertdata(String name, String role, String assignedTask, String email, String contactNumber, String availability) {
	    boolean isSuccess = false;
	    PreparedStatement pstmt = null;

	    try {
	        // DB Connection Calling
	        con = DBconnecting.getConnection();

	        // SQL Query
	        String sql = "INSERT INTO staff (name, role, assignedTask, email, contactNumber, availability) VALUES (?, ?, ?, ?, ?, ?)";

	        // Create a PreparedStatement
	        pstmt = con.prepareStatement(sql);
	        pstmt.setString(1, name);
	        pstmt.setString(2, role);
	        pstmt.setString(3, assignedTask);
	        pstmt.setString(4, email);
	        pstmt.setString(5, contactNumber);
	        pstmt.setString(6, availability);

	        // Execute the query
	        int rs = pstmt.executeUpdate();

	        if (rs > 0) {
	            isSuccess = true;
	        } else {
	            isSuccess = false;
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    } finally {
	        try {
	            if (pstmt != null) {
	                pstmt.close();
	            }
	            if (con != null) {
	                con.close();
	            }
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	    }
	    return isSuccess;
	}
	
			
	
	//Read data function
	//GetById function 
	public static List<StaffModel> getById(String Id){
		int convertedID = Integer.parseInt(Id);
		
		ArrayList <StaffModel> staff = new ArrayList<>();
		
		try {
			//DB Connection Calling
			con = DBconnecting.getConnection();
			stmt = con.createStatement();
			
			//Query
			String sql = "select * from staff where id = '"+convertedID+"'";

			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				int staffId = rs.getInt(1);
				String name = rs.getString(2);
				String role = rs.getString(3);
				String assignedTask = rs.getString(4);
				String email = rs.getString(5);	
				String contactNumber = rs.getString(6);
				String availability = rs.getString(7);
				
				StaffModel st = new StaffModel(staffId,name,role,assignedTask,email,contactNumber,availability);
				staff.add(st);
			}	
			}
		catch(Exception e){
			e.printStackTrace();
			
		}
		return staff;
	}
	
	//Get all data
	
	public static List<StaffModel> getAllStaff(){
		
	     ArrayList <StaffModel> staffs = new ArrayList<>();
	     
	     try {
				//DB Connection Calling
				con = DBconnecting.getConnection();
				stmt = con.createStatement();
				
				//Query
				String sql ="select * from staff ";
				rs = stmt.executeQuery(sql);
				
				while(rs.next()) {
					int staffId = rs.getInt(1);
					String name = rs.getString(2);
					String role = rs.getString(3);
					String assignedTask = rs.getString(4);
					String email = rs.getString(5);	
					String contactNumber = rs.getString(6);
					String availability = rs.getString(7);
					
					StaffModel st = new StaffModel(staffId,name,role,assignedTask,email,contactNumber,availability);
					staffs.add(st);
				}	
				}
			catch(Exception e){
				e.printStackTrace();
				
			}
			return staffs;
	}
	
	//update Data
		public static boolean updatedata(String staffid, String name, String role, String assignedTask, String email, String contactNumber, String availability) {
			try {
				//DB Connection Calling
				con = DBconnecting.getConnection();
				stmt = con.createStatement();
				
				//SQL Query
				String sql = "update staff set name='"+name+"',role='"+role+"',assignedTask='"+assignedTask+"',email='"+email+"',contactNumber='"+contactNumber+"',availability='"+availability+"' where staffId='"+staffid+"'";

				
				int rs = stmt.executeUpdate(sql);
				if(rs > 0) {
					isSuccess = true;
				}
				else {
					isSuccess = false;
				}
				 
				}
			catch(Exception e) {
				e.printStackTrace();			
			}
			return isSuccess;
		}
		
		//delete data function
		public static boolean deletedatas(String staffId) {
			int convID = Integer.parseInt(staffId);
			try {
				//DB Connection Calling
				con = DBconnecting.getConnection();
				stmt = con.createStatement();
				String sql = "delete from staff where staffId = '"+convID+"'";

				
				int rs = stmt.executeUpdate(sql);
				if(rs > 0) {
					isSuccess = true;
				}
				else {
					isSuccess = false;
				}
				
			}catch(Exception e){
				e.printStackTrace();
			}
			return isSuccess;
			
		}
	
	}