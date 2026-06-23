package StaffPackage;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class insertServelet
 */
@WebServlet("/insertServelet")
public class insertServelet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
   
	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String name =request.getParameter("name");
		String role =request.getParameter("role");
		String assignedTask =request.getParameter("assignedTask");
		String email =request.getParameter("email");
		String contactNumber =request.getParameter("contactNumber");
		String availability =request.getParameter("availability");
		
		boolean isTrue = StaffControl.insertdata(name, role, assignedTask, email, contactNumber, availability);
		
		if(isTrue == true) {
			String alertMessage ="Data insrted Successfully***";
			response.getWriter().println("<script> alert('"+alertMessage+"');window.location.href='staffGetAllServelet'</script>");
		}
		else {
			RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
			dis2.forward(request, response);
		}
		
	}

}
