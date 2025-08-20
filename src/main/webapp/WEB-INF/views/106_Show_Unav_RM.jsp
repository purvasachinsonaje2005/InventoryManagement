<%@page import="ds.r3sys.model.RawMaterial" %>
<%@page import="java.util.*" %>
<%@page import="java.sql.*" %>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Unavailable Items</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-image: url('https://images.pexels.com/photos/7125598/pexels-photo-7125598.jpeg?auto=compress&cs=tinysrgb&w=600'); /* Background image URL */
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
            max-width: 800px; /* Increased width for better layout */
            background-color: rgba(255, 255, 255, 0.7); /* Transparent white */
            padding: 30px; /* Increased padding for better spacing */
            border-radius: 12px; /* Rounded corners for the container */
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.2); /* Enhanced box shadow for better appearance */
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            background-color: rgba(255, 255, 255, 0.9); /* Semi-transparent table background */
        }
        
        th, td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }
        
        th {
            background-color: #b2f5d7; /* Light pista green color for headers */
            color: #000; /* Black text color */
            text-transform: uppercase;
            border-top-left-radius: 12px; /* Rounded corners for the top-left corner */
            border-top-right-radius: 12px; /* Rounded corners for the top-right corner */
        }
        
        tr:hover {
            background-color: #f5f5f5; /* Light grey background for row hover effect */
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

        @media (max-width: 768px) {
            table, th, td {
                font-size: 14px;
            }

            .container {
                padding: 20px;
                max-width: 90%;
            }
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
        <% List<RawMaterial> rawMaterials = (List<RawMaterial>) request.getAttribute("unavRawList"); %>
        <table border="1">
            <thead>
                <tr>
                    <th colspan="5">View Unavailable Raw Material Items</th>
                </tr>
                <tr>
                    <th>Id</th>
                    <th>Name</th>
                    <th>Quantity</th>
                    <th>Unit</th>
                    <th>Cost Per Unit</th>
                </tr>
            </thead>
            <tbody>
                <% for (RawMaterial r : rawMaterials) { 
                    if (r.getRquantity() == 0) { %>
                        <tr>
                            <td><%= r.getRid() %></td>
                            <td><%= r.getRname() %></td>
                            <td><%= r.getRquantity() %></td>
                            <td><%= r.getRunit() %></td>
                            <td><%= r.getRcost() %></td>
                        </tr>
                <% } } %>
            </tbody>
        </table>
    </div>
</body>
</html>
