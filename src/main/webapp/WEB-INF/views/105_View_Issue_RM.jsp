<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@page import="ds.r3sys.dao.IssueRawDao"%>
<%@page import ="ds.r3sys.model.IssueRaw"%>
<%@page import ="java.util.*"%>
<%@page import ="java.sql.*"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Issued Raw Material Items</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-image: url('https://images.pexels.com/photos/7125598/pexels-photo-7125598.jpeg?auto=compress&cs=tinysrgb&w=600'); /* Background image URL */
            background-size: cover; /* Cover the entire screen */
            background-position: center;
            margin: 0;
            padding: 20px;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .container {
            width: 100%;
            max-width: 900px; /* Increased width for a larger table */
            background-color: rgba(255, 255, 255, 0.9); /* Semi-transparent white background */
            padding: 20px;
            border-radius: 8px; /* Rounded corners for the container */
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1); /* Box shadow for better appearance */
        }

        h2.form-title {
            text-align: center;
            margin: 0 0 20px 0; /* Margin bottom to separate from table */
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px; /* Adds space between the table and container */
        }

        th, td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        th {
            background-color: #d0f0c0; /* Light pista green color */
            color: #333; /* Darker text color for contrast */
            text-transform: uppercase;
            border-top-left-radius: 8px; /* Rounded corners for the top-left corner */
            border-top-right-radius: 8px; /* Rounded corners for the top-right corner */
        }

        tr:hover {
            background-color: #f5f5f5; /* Light grey background on hover */
        }

        td:last-child {
            border-bottom-left-radius: 8px; /* Rounded corners for the bottom-left corner */
            border-bottom-right-radius: 8px; /* Rounded corners for the bottom-right corner */
        }

        form {
            display: inline; /* Inline display for the delete button form */
        }

        button {
            background-color: #e74c3c; /* Red color for delete button */
            border: none;
            color: white;
            padding: 6px 12px;
            border-radius: 4px;
            cursor: pointer;
        }

        button:hover {
            background-color: #c0392b; /* Darker red on hover */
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
        <h2 class="form-title">View Issued Raw Material</h2>
        <table>
            <thead>
                <tr>
                    <th colspan="8">Issued Raw Material List</th>
                </tr>
                <tr>
                    <th>ID</th>
                    <th>Issuer Name</th>
                    <th>Quantity</th>
                    <th>Date</th>
                    <th>Raw ID</th>
                    <th>Material Name</th>
                    <th>Time</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <% 
                List<IssueRaw> issueMaterials = (List<IssueRaw>)request.getAttribute("issueRawList");
                if (issueMaterials != null && !issueMaterials.isEmpty()) { 
                    for (IssueRaw c : issueMaterials) { %>
                        <tr>
                            <td><%= c.getIrid() %></td>
                            <td><%= c.getIrname() %></td>
                            <td><%= c.getIrquantity() %></td>
                            <td><%= c.getRdate() %></td>
                            <td><%= c.getRid() %></td>
                            <td><%= c.getRname() %></td>
                            <td><%= c.getRtime() %></td>
                            <td>
                                <form action="delIssueRaw" method="post">
                                    <input type="hidden" name="irid" value="<%= c.getIrid() %>">
                                    <button type="submit">Delete</button>
                                </form>
                            </td>
                        </tr>
                <% } } else { %>
                    <tr>
                        <td colspan="8">No records found.</td>
                    </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</body>
</html>
