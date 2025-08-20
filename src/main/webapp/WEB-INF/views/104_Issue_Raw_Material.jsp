<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Issue Raw Material</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        html, body {
            height: 100%; /* Ensure full height for vertical centering */
            margin: 0; /* Remove default margin */
            background-image: url('https://images.pexels.com/photos/7125598/pexels-photo-7125598.jpeg?auto=compress&cs=tinysrgb&w=600'); /* Background image URL */
            background-size: cover; /* Cover the entire screen */
            background-position: center;
            background-attachment: fixed;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .container {
            max-width: 700px; /* Increased width for a larger form box */
            background-color: rgba(0, 0, 0, 0.7); /* Transparent black color */
            padding: 50px; /* Increased padding for more space inside the form */
            border-radius: 12px; /* Rounded corners */
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.2); /* Enhanced box shadow for better appearance */
        }
        .form-title {
            margin-bottom: 20px;
            text-align: center;
            color: #fff; /* White text color for better contrast */
        }
        .form-control {
            border-radius: 4px; /* Rounded corners for inputs */
            font-size: 14px; /* Smaller font size for inputs */
            padding: 12px; /* Increased padding inside inputs */
        }
        .btn-primary {
            background-color: #007bff; /* Red color */
            border-color: #e53935;
            border-radius: 4px; /* Rounded corners for the button */
        }
        .btn-primary:hover {
            background-color: #c62828; /* Darker red on hover */
            border-color: #b71c1c;
        }
        .form-group label {
            color: #fff; /* White color for labels to contrast with the dark background */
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
        <h2 class="form-title">Issue Raw Material</h2>
        <form action="issueNewRaw" method="post">
            <div class="form-group">
                <label for="rawId">Raw Materials Issued ID</label>
                <input type="text" class="form-control" id="rawId" name="irid" placeholder="Enter Issued raw material ID" required>
            </div>
            <div class="form-group">
                <label for="rawId">Raw ID</label>
                <input type="text" class="form-control" id="rawId" name="rid" placeholder="Enter raw material ID" required>
            </div>
            <div class="form-group">
                <label for="rawName">Raw Name</label>
                <input type="text" class="form-control" id="rawName" name="rname" placeholder="Enter raw material name" required>
            </div>
            <div class="form-group">
                <label for="issuerName">Issuer Name</label>
                <input type="text" class="form-control" id="issuerName" name="irname" placeholder="Enter issuer's name" required>
            </div>
            <div class="form-group">
                <label for="quantity">Quantity</label>
                <input type="number" class="form-control" id="quantity" name="irquantity" placeholder="Enter quantity" required>
            </div>
            <div class="form-group">
                <label for="issueDate">Issue Date</label>
                <input type="date" class="form-control" id="issueDate" name="rdate" required>
            </div>
            <div class="form-group">
                <label for="issueTime">Issue Time</label>
                <input type="time" class="form-control" id="issueTime" name="rtime" required>
            </div>
            <button type="submit" class="btn btn-primary btn-block">Issue Material</button> <!-- Full-width button -->
        </form>
    </div>
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
