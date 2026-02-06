<%@ page import="java.util.List" %>
<%@ page import="model.Employee" %>
<%@ page import="dao.EmployeeDAO" %>

<!DOCTYPE html>
<html>
<head>
    <title>View Employees</title>
    <style>
        table {
            border-collapse: collapse;
            width: 80%;
        }
        th, td {
            border: 1px solid black;
            padding: 8px;
            text-align: center;
        }
        th {
            background-color: #f2f2f2;
        }
        a {
            text-decoration: none;
            color: red;
        }
    </style>
</head>
<body>

<h2>Employee List</h2>

<table>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>Department</th>
        <th>Action</th>
    </tr>

<%
    List<Employee> list = EmployeeDAO.getAllEmployees();
    for (Employee e : list) {
%>
    <tr>
        <td><%= e.getId() %></td>
        <td><%= e.getName() %></td>
        <td><%= e.getEmail() %></td>
        <td><%= e.getDepartment() %></td>
        <td>
            <a href="deleteEmployee?id=<%= e.getId() %>">Delete</a>
        </td>
    </tr>
<%
    }
%>

</table>

<br>
<a href="index.jsp">Back to Home</a>

</body>
</html>