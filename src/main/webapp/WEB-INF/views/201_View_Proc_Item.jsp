<%@page import="ds.r3sys.dao.ProcessedItemDao"%>
<%@page import ="ds.r3sys.model.ProcessedItem"%>
<%@page import ="java.util.*"%>
<%@page import ="java.sql.*"%>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Processed Items</title>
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
            position: relative; /* Position relative for the back button positioning */
        }
        
        .container {
            width: 100%;
            max-width: 800px; /* Increased max-width for better layout */
            background-color: rgba(255, 255, 255, 0.9); /* Semi-transparent white background */
            padding: 20px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            border-radius: 10px; /* Rounded corners */
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px; /* Adds space between the table and container */
            background-color: rgba(255, 255, 255, 0.8); /* Semi-transparent white background for the table */
        }
        
        th, td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }
        
        th {
            background-color: #d8f4d8; /* Light pista green color for table headers */
            color: #333; /* Dark text color */
            text-transform: uppercase;
        }
        
        tr:hover {
            background-color: #f1f1f1; /* Light gray background on hover */
        }
        
        a {
            color: #007bff; /* Blue color for links */
            text-decoration: none;
            display: block;
            padding: 12px;
        }
        
        a:hover {
            background-color: #e2e6ea; /* Light gray background on hover */
            color: #0056b3; /* Darker blue on hover */
        }

        button {
            background-color: #dc3545; /* Red color for delete button */
            border: none;
            color: white;
            padding: 8px 16px;
            text-align: center;
            text-decoration: none;
            display: inline-block;
            font-size: 14px;
            margin: 4px 2px;
            border-radius: 4px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        button:hover {
            background-color: #c82333; /* Darker red on hover */
        }

        .back-button {
            position: absolute;
            top: 20px;
            left: 20px;
            width: 30px; /* Circle diameter */
            height: 30px; /* Circle diameter */
            border-radius: 50%; /* Makes it a circle */
            background-color: black; /* Circle color */
            color: white; /* Arrow color */
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px; /* Arrow size */
            text-decoration: none;
            text-align: center;
        }

        .back-button:hover {
            background-color: #333; /* Darker shade on hover */
        }
    </style>
</head>
<body>
    <a href="javascript:history.back()" class="back-button">&larr;</a>
    <div class="container">
        <h2 style="text-align: center;">View Processed Items</h2>
        <table border="1">
            <thead>
                <tr>
                    <th>Id</th>
                    <th>Cost Per Unit</th>
                    <th>Name</th>
                    <th>Quantity</th>
                    <th>Unit</th>
                    <th>Issue</th>
                    <th>Delete</th>
                </tr>
            </thead>
            <tbody>
                <% List<ProcessedItem> processedItems = (List<ProcessedItem>)request.getAttribute("procList");
                if (processedItems != null && !processedItems.isEmpty()) {
                    for(ProcessedItem c : processedItems) { %>
                        <tr>
                            <td><%=c.getPid()%></td>
                            <td><%=c.getPcost()%></td>
                            <td><%=c.getPname()%></td>
                            <td><%=c.getPquantity()%></td>
                            <td><%=c.getPunit()%></td>
                            <td><a href="issueProcessed?Pid=<%=c.getPid()%>">Issue</a></td>
                            <td>
                                <form action="deletePI" method="post" style="display: inline;">
                                    <input type="hidden" name="pid" value="<%=c.getPid()%>">
                                    <button type="submit">Delete</button>
                                </form>
                            </td>
                        </tr>
                    <% } 
                } %>
            </tbody>
        </table>
    </div>
</body>
</html>
