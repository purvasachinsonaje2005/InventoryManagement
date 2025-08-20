<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@page import="ds.r3sys.dao.IssueProcessedDao"%>
<%@page import ="ds.r3sys.model.IssueProcessed"%>
<%@page import ="java.util.*"%>
<%@page import ="java.sql.*"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Issued Processed Items</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-image: url('https://www.gsghome.com/wp-content/uploads/2020/04/inventory-management-1.jpg'); /* Background image URL */
            background-size: cover; /* Cover the entire page */
            background-position: center; /* Center the background image */
            margin: 0;
            padding: 20px;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        
        .container {
            width: 100%;
            max-width: 800px;
            background-color: rgba(144, 238, 144, 0.7); /* Transparent pista green background */
            padding: 20px;
            border-radius: 10px; /* Rounded corners */
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px; /* Adds space between the table and container */
            background-color: rgba(255, 255, 255, 0.8); /* Semi-transparent white background for table */
        }
        
        th, td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }
        
        th {
            background-color: white; /* White background for header */
            color: #333; /* Dark text color for contrast */
            text-transform: uppercase;
        }
        
        tr:hover {
            background-color: rgba(255, 255, 255, 0.3); /* Light white background on hover */
        }
        
        a {
            color: #333;
            text-decoration: none;
            display: block;
            padding: 12px;
        }
        
        a:hover {
            background-color: #b9936c; /* Highlight color on hover */
            color: brown;
        }
        
        .btn-primary {
            background-color: #28a745; /* Green button color */
            border: none;
            padding: 10px 20px;
            font-size: 16px;
            border-radius: 5px; /* Rounded corners for button */
            color: white; /* White text color */
            display: block;
            margin: 20px auto; /* Center button horizontally */
            transition: background-color 0.3s;
        }
        
        .btn-primary:hover {
            background-color: #218838; /* Darker green on hover */
        }
        
        .text-center {
            text-align: center;
        }
        
        .back-button {
            position: fixed;
            top: 20px;
            left: 20px;
            background-color: rgba(0, 0, 0, 0.7); /* Semi-transparent black */
            color: #fff;
            padding: 10px 15px;
            border-radius: 50%;
            text-decoration: none;
            font-size: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: background-color 0.3s, transform 0.3s;
        }
        .back-button:hover {
            background-color: rgba(0, 0, 0, 0.9); /* Darker on hover */
            transform: scale(1.1); /* Slight zoom effect */
        }
    </style>
</head>
<body>
<a href="javascript:history.back()" class="back-button">&#x2190;</a> <!-- Back button with left arrow -->
    <div class="container">
        <h2 class="text-center">Issue Processed Raw</h2>
        <table>
            <thead>
                <tr>
                    <th>Id</th>
                    <th>Issuer Name</th>
                    <th>Quantity</th>
                    <th>Date</th>
                    <th>PID</th>
                    <th>Item Name</th>
                    <th>Time</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <% List<IssueProcessed> issueProcesseds = (List<IssueProcessed>)request.getAttribute("issueProcessedList"); %>
                <% if (issueProcesseds != null && !issueProcesseds.isEmpty()) { %>
                    <% for(IssueProcessed c : issueProcesseds) { %>
                        <tr>
                            <td><%=c.getIpid()%></td>
                            <td><%=c.getIpname()%></td>
                            <td><%=c.getIpquantity()%></td>
                            <td><%=c.getPdate()%></td>
                            <td><%=c.getPid()%></td>
                            <td><%=c.getPname()%></td>
                            <td><%=c.getPtime()%></td>
                            <td>
                                <form action="deleteIssuePI" method="post">
                                    <input type="hidden" name="ipid" value="<%=c.getIpid()%>">
                                    <button type="submit" class="btn-primary">Delete</button>
                                </form>
                            </td>
                        </tr>
                    <% } %>
                <% } %>
            </tbody>
        </table>
    </div>
</body>
</html>
