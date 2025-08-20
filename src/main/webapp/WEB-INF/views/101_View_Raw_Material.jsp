<%@page import="ds.r3sys.dao.RawMaterialDao"%>
<%@page import="ds.r3sys.model.RawMaterial"%>
<%@page import="java.util.*"%>
<%@page import="java.sql.*"%>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
    <title>View Raw Material Items</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-image: url('https://images.pexels.com/photos/7125598/pexels-photo-7125598.jpeg?auto=compress&cs=tinysrgb&w=600'); /* Background Image URL */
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
            max-width: 900px; /* Increased max-width for larger tables */
            background-color: rgba(255, 255, 255, 0.9); /* Semi-transparent white background */
            padding: 20px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            border-radius: 10px; /* Rounded corners for the container */
        }
        
         table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px; /* Adds space between the table and container */
        }
        
        th, td {
            padding: 15px; /* Increased padding */
            text-align: center;
            border-bottom: 1px solid #ddd;
        }
        
        th {
            background-color: #8B4513; /* Brown background for header */
            color: #fff; /* White text color for contrast */
            text-transform: uppercase;
        }
        
        tr:nth-child(even) {
            background-color: #f9f9f9; /* Alternate row color */
        }
        
        tr:hover {
            background-color: #f1f1f1; /* Highlight color on hover */
        }
        
        a {
            color: #8B4513; /* Brown color for links */
            text-decoration: none;
        }
        
        a:hover {
            color: #5d3a1e; /* Darker brown on hover */
        }
        
        button {
            background-color: #8B4513; /* Brown color for delete button */
            border: none;
            color: white;
            padding: 8px 16px;
            text-align: center;
            text-decoration: none;
            display: inline-block;
            font-size: 14px;
            border-radius: 4px;
            cursor: pointer;
        }
        
        button:hover {
            background-color: #6f3e1a; /* Darker brown on hover */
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
        <table border="1">
            <thead>
                <tr>
                    <th colspan="7">View Raw Material Items</th>
                </tr>
                <tr>
                    <th>Id</th>
                    <th>Name</th>
                    <th>Quantity</th>
                    <th>Unit</th>
                    <th>Cost Per Unit</th>
                    <th>Issue</th>
                    <th>Delete</th>
                </tr>
            </thead>
            <tbody>
                <% List<RawMaterial> rawMaterials = (List<RawMaterial>)request.getAttribute("rawList"); %>
                <% if (rawMaterials != null && !rawMaterials.isEmpty()) { %>
                    <% for (RawMaterial c : rawMaterials) { %>
                        <tr>
                            <td><%= c.getRid() %></td>
                            <td><%= c.getRname() %></td>
                            <td><%= c.getRquantity() %></td>
                            <td><%= c.getRunit() %></td>
                            <td><%= c.getRcost() %></td>
                            <td><a href="issueRaw?Rid=<%= c.getRid() %>">Issue</a></td>
                            <td>
                                <form action="delRaw" method="post" style="display:inline;">
                                    <input type="hidden" name="rid" value="<%= c.getRid() %>">
                                    <button type="submit">Delete</button>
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
