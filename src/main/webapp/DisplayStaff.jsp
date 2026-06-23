<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Staff Members</title>

<style>
    @import url('https://fonts.googleapis.com/css2?family=Roboto:wght@700&display=swap');
    
    body {
        background-color: rgb(197, 142, 249);
        font-family: 'Roboto', sans-serif;
    }

    h1 {
        font-weight: bold;
        font-style: italic;
        font-size: 28px;
        width: 78%; 
        background-color: white;
        text-align: center;
        padding: 10px;
        margin: 20px auto;
        border-radius: 10px;
    }
    
     .add-staff-button {
        
        margin-left: 10%;
        margin-bottom: 20px;
        float: left; 
        padding: 8px 16px;
        background-color: purple;
        color: white;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        font-size: 14px;
    }

    .add-staff-button:hover {
        background-color: darkviolet; /* Change color when hovering */
    }

    table {
        width: 80%;
        border-collapse: collapse;
        margin: auto;
    }

    th, td {
        padding: 12px;
        text-align: left;
        border: 1px solid #ddd;
    }

    th {
        background-color: white; 
    }

    tr:nth-child(even) {
        background-color: #e6f7ff;
    }

    tr:nth-child(odd) {
        background-color: #ffe6f2; 
    }

    tr:hover {
        background-color: white;
    }

   
    button {
        padding: 8px 16px;
        background-color: purple;
        color: white;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        font-size: 14px;
        margin: 0 5px; 
    }

    button:hover {
        background-color: darkviolet; 
    }

    /* Display buttons in same lines */
    .action-buttons {
        display: flex;
        justify-content: flex-start; 
        gap: 10px; 
    }
    
    #searchInput {
        padding: 10px;
        border: 2px solid #ddd;
        border-radius: 4px;
        background-color: #D8BFD8; 
        width: 20%;
        font-size: 16px;
        float: right;
        margin-right: 10%;
        margin-bottom: 20px;
    }
</style>
</head>
<body>

<h1>Staff Members</h1>

<a href="insert.jsp">
        <button class="add-staff-button">Add Staff</button>
    </a>

<input type="text" id="searchInput" placeholder="search...">

<table>
<tr>
    <th>STAFF ID</th>
    <th>NAME</th>
    <th>ROLE</th>
    <th>ASSIGNED TASK</th>
    <th>EMAIL</th>
    <th>CONTACT NUMBER</th>
    <th>AVAILABILITY</th>
    <th>Action</th>
</tr>

<c:forEach var="staff" items="${allStaff}">
<tr>      
    <td>${staff.staffId}</td>    
    <td>${staff.name}</td> 
    <td>${staff.role}</td> 
    <td>${staff.assignedTask}</td> 
    <td>${staff.email}</td> 
    <td>${staff.contactNumber}</td>  
    <td>${staff.availability}</td> 
    <td> 
    <div class="action-buttons">
        <a href = "Update.jsp?staffId=${staff.staffId}&name=${staff.name}&role=${staff.role}&assignedTask=${staff.assignedTask}&email=${staff.email}&contactNumber=${staff.contactNumber}&availability=${staff.availability}">   
            <button>Update</button> 
        </a>
    
        <form action="DeleteServelet" method="post">
            <input type="hidden" name="staffId" value="${staff.staffId}">
            <button>Delete</button>
        </form>
    </div>
    </td>
</tr>
</c:forEach>

</table>

<script type="text/javascript">
    var input = document.getElementById("searchInput");
    input.addEventListener("keyup", function() {
        var filter = input.value.toUpperCase();
        var table = document.querySelector("table");
        var tr = table.getElementsByTagName("tr");

        for (var i = 1; i < tr.length; i++) {
            var td = tr[i].getElementsByTagName("td");
            var showRow = false;
            
            for (var j = 0; j < td.length; j++) {
                if (td[j]) {
                    var textValue = td[j].textContent || td[j].innerText;
                    if (textValue.toUpperCase().indexOf(filter) > -1) {
                        showRow = true;
                        break;
                    }
                }
            }

            tr[i].style.display = showRow ? "" : "none";
        }
    });
</script>

</body>
</html>
