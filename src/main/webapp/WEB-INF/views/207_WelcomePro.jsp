<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Processed Items</title>
    <!-- Bootstrap CSS for styling -->
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <!-- FontAwesome for the back arrow icon -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            background-image: url('https://images.pexels.com/photos/6621441/pexels-photo-6621441.jpeg?auto=compress&cs=tinysrgb&w=600'); /* Background image URL */
            background-size: cover; /* Cover the entire screen */
            background-position: center;
            margin: 0;
            padding: 0;
            color: #fff; /* White text color for better readability */
            display: flex;
            flex-direction: column; /* Arrange items in a column */
            align-items: center; /* Center content horizontally */
            justify-content: center; /* Center content vertically */
            height: 100vh; /* Full viewport height */
            text-align: center; /* Center text horizontally */
            position: relative; /* For positioning the back button */
        }
        .container {
            max-width: 500px; /* Increased size of the container */
            margin: 20px auto; /* Adds space around the container */
            background-color: rgba(124, 252, 0, 0.3); /* Transparent pista green background */
            padding: 25px; /* Increased padding */
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.3);
            display: flex;
            flex-direction: column;
            align-items: center; /* Center items horizontally */
            height: auto; /* Adjust height based on content */
        }
        
        .menu-box {
            list-style: none;
            padding: 0;
            margin: 0;
            text-align: center; /* Center menu items */
        }
        .menu-box li {
            margin-bottom: 15px; /* Increased margin between items */
        }
        .menu-box a {
            display: inline-block;
            padding: 15px; /* Increased padding */
            background-color: #000; /* Black color for buttons */
            color: #fff; /* White text color for menu items */
            text-decoration: none;
            border-radius: 5px;
            transition: background-color 0.3s, transform 0.3s;
            width: 100%; /* Make buttons full width of the container */
            max-width: 400px; /* Limit width for larger screens */
        }
        .menu-box a:hover {
            background-color: #333; /* Darker black on hover */
            transform: scale(1.05); /* Subtle pop-up effect */
        }
        .header {
            font-size: 48px; /* Increased font size for header */
            color: #fff; /* White color for header */
            font-weight: bold; /* Make the header text bold */
            text-shadow: 2px 2px 8px rgba(0, 0, 0, 0.8); /* Add shadow for better readability */
            margin-bottom: 60px; /* Increased space between header and container */
            position: relative; /* For positioning the pseudo-element */
        }
        .header::before {
            content: '';
            position: absolute;
            left: 50%;
            top: 50%;
            transform: translate(-50%, -50%);
            width: 100%;
            height: 100%;
            background: linear-gradient(135deg, rgba(255, 255, 255, 0.3), rgba(0, 0, 0, 0.3));
            border-radius: 50%;
            z-index: -1; /* Behind the text */
        }
        .back-button {
            position: absolute;
            top: 20px;
            left: 20px;
            background-color: rgba(0, 0, 0, 0.5); /* Semi-transparent black background */
            color: #fff; /* White color for text/icon */
            border: none;
            padding: 10px;
            border-radius: 50%;
            cursor: pointer;
            font-size: 24px;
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

    <div class="header">Processed Items</div> <!-- Centered and unique header -->

    <div class="container">
        <h2>Menu</h2> <!-- Display the heading name inside the menu box -->
        <ul class="menu-box">
            <li><a href="addPro">Add Processed Items</a></li>
            <li><a href="viewPI">View Processed Items</a></li>
            <li><a href="updatePI">Update Processed Items</a></li>
            <li><a href="viewIssueProcessed">View All Issued Processed Items</a></li>
            <li><a href="showUnaPI">View All Unavailable Items</a></li>
        </ul>
    </div>
</body>
</html>
