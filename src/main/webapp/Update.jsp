<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: Arial, sans-serif;
        background-color: rgba(113, 99, 186, 255);  /* Purple background */
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .form-container {
        background-color: #ffe6f0; /* Very light pink */
        padding: 20px;
        border-radius: 8px;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        width: 400px;
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
    }

    label {
        display: block;
        margin-bottom: 8px;
        font-weight: bold;
    }

    input[type="text"],
    input[type="email"],
    select {
        width: 100%;
        padding: 10px;
        margin-bottom: 20px;
        border: 1px solid #ccc;
        border-radius: 4px;
    }

    button {
        width: 100%;
        padding: 12px;
        background-color: rgb(183, 80, 183);;
        color: white;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        font-size: 16px;
    }

    button:hover {
        background-color: #601445;
    }
</style>
</head>
<body>
<%
String staffId = request.getParameter("staffId");
String name = request.getParameter("name");
String role = request.getParameter("role");
String assignedTask = request.getParameter("assignedTask");
String email = request.getParameter("email");
String contactNumber = request.getParameter("contactNumber");
String availability = request.getParameter("availability");

%>

<div class="form-container">
        <h2>Update Staff Account</h2>
        <form action="UpdateServelet" method="POST" id="update-form">
            
             <label for="staffId">Staff ID:</label>
        <input type="text" id="staffId" name="staffId" value="<%=staffId%>" readonly>
            
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<%=name%>" required>

            <label for="role">Role:</label>
            <select id="role" name="role" value="<%=role%>" required>
                <option value="" disabled selected>Select a role</option>
                <option value="Admin">Admin</option>
                <option value="Event Manager">Event Manager</option>
                <option value="Event Coordinator">Event Coordinator</option>
                <option value="Support">Support</option>
                <option value="Vendor">Vendor</option>
                <option value="Finance">Finance</option>
                <option value="Marketing Specialist">Marketing Specialist</option>
                <option value="Other">Other</option>
            </select>

            <label for="assignedTask">Assigned Task:</label>
            <select id="assignedTask" name="assignedTask" value="<%=assignedTask%>" required>
                <option value="" disabled selected>Select a task</option>
                <option value="Event Setup">Event Setup</option>
                <option value="Technical Support">Technical Support</option>
                <option value="Decorations">Decorations</option>
                <option value="Catering Support">Catering Support</option>
                <option value="Customer Service">Customer Service</option>
                <option value="Other">Other</option>
            </select>

            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<%=email%>" required>

            <label for="contactNumber">Contact Number:</label>
            <input type="text" id="contactNumber" name="contactNumber" value="<%=contactNumber%>" required>

            <label for="availability">Availability:</label>
            <select id="availability" name="availability" value="<%=availability%>" required>
                <option value="" disabled selected>Select availability</option>
                <option value="Full-time">Full-time</option>
                <option value="Part-time">Part-time</option>
                <option value="On-call">On-call</option>
            </select>

            <button type="submit">Submit</button>
        </form>
    </div>
    
     <script>
        document.addEventListener("DOMContentLoaded", function() {
            const form = document.getElementById("update-form");
            const contactInput = document.getElementById("contactNumber");

            form.addEventListener("submit", function(event) {
                const contactValue = contactInput.value;

                //  to validate phone number between 10 and 16 digits
                const phonePattern = /^\d{10,16}$/;

                if (!phonePattern.test(contactValue)) {
                    alert("Please enter a valid contact number with 10 to 16 digits.");
                    event.preventDefault(); // if validation fails,prevents submission
                }
            });
        });
    </script>
</body>
</html>