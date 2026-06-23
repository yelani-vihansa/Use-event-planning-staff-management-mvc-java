package StaffPackage;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/UpdateServelet")
public class UpdateServelet extends HttpServlet {
	private static final long serialVersionUID = 1L;
   

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {}
	

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String staffId =request.getParameter("staffId");
		String name =request.getParameter("name");
		String role =request.getParameter("role");
		String assignedTask =request.getParameter("assignedTask");
		String email =request.getParameter("email");
		String contactNumber =request.getParameter("contactNumber");
		String availability =request.getParameter("availability");
		
		boolean isTrue;
		isTrue = StaffControl.updatedata(staffId, name, role, assignedTask, email, contactNumber, availability);
		
		if(isTrue == true) {
			List<StaffModel> staffdetails = StaffControl.getById(staffId);
			request.setAttribute("staffdetails", staffdetails);
			
			String alertMessage ="Data Updated Successfully***";
			response.getWriter().println("<script> alert('"+alertMessage+"');window.location.href='staffGetAllServelet'</script>");
		}
		else {
			RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
			dis2.forward(request, response);
		}
	}

}
