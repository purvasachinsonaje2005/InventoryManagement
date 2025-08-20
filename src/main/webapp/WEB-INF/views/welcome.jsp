<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Welcome</title>
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <!-- Bootstrap CSS for styling -->
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            display: flex;
            min-height: 100vh;
            background-image: url('https://images.pexels.com/photos/6694543/pexels-photo-6694543.jpeg?auto=compress&cs=tinysrgb&w=600');
            background-size: cover;
            background-position: center;
            color: #fff;
        }
        .sidebar {
            position: fixed;
            top: 0;
            left: 0;
            width: 250px;
            height: 100%;
            background: rgba(0, 0, 0, 0.7); /* Transparent dark background */
            padding-top: 20px;
            display: flex;
            flex-direction: column;
            align-items: center;
            box-shadow: 2px 0 10px rgba(0, 0, 0, 0.5);
            padding-bottom: 60px; /* Extra space at the bottom for the Log Out button */
        }
        .sidebar h2 {
            color: white;
            margin-bottom: 20px;
            font-family: 'Lucida Handwriting', cursive;
        }
        .sidebar a {
            color: #fff;
            padding: 15px;
            text-decoration: none;
            width: 100%;
            text-align: center;
            font-size: 18px;
            border-bottom: 1px solid #444;
            display: block;
        }
        .sidebar a:hover {
            background: #444;
        }
        .sidebar a i {
            margin-right: 10px;
        }
        .sidebar .logout-button {
            margin-top: auto; /* Pushes the button to the bottom of the sidebar */
            width: 100%;
            background-color: #007bff; /* Bootstrap danger color for log out */
            color: white;
            text-align: center;
            padding: 15px;
            border: none;
            cursor: pointer;
            font-size: 18px;
            text-decoration: none;
        }
        .sidebar .logout-button:hover {
            background-color: #dc3545 ; /* Darker red on hover */
        }
        .main-content {
            margin-left: 250px;
            width: calc(100% - 250px);
            padding: 20px;
        }
        
        
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px; /* Adds space between the table and content */
            background-color: rgba(255, 255, 255, 0.9); /* Semi-transparent white background for table */
        }
        
        th {
            background-color: rgba(144, 238, 144, 0.7); /* Transparent pista green background for header */
            color: #333; /* Dark text color for contrast */
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }
        
        td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }
    </style>
</head>
<body>
    <div class="sidebar">
        <h2>MENU</h2>
        <a href="welcomeRaw"><i class="fas fa-box"></i> Raw Material</a>
        <a href="welcomePr"><i class="fas fa-boxes"></i> Processed Material</a>
        <a href="changeP"><i class="fas fa-key"></i> Change Password</a>
        <!-- Add more menu items here if needed -->
        <a href="logout" class="logout-button">Log Out</a> <!-- Log Out Button -->
    </div>
   
    
</body>
</html>
