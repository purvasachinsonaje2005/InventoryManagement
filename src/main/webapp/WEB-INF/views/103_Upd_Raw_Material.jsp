<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Raw Material</title>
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
            max-width: 800px; /* Increased width for a larger form box */
            background-color: rgba(0, 0, 0, 0.7); /* Semi-transparent dark background */
            padding: 40px; /* Increased padding for more space inside the form */
            border-radius: 8px; /* Rounded corners */
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2); /* Box shadow for better appearance */
        }
        .form-title {
            margin-bottom: 20px;
            text-align: center; /* Center the title */
            color: #f8f9fa; /* Light color for readability */
        }
        .form-control {
            border-radius: 4px; /* Rounded corners for inputs */
        }
        .btn-primary {
            background-color: #007bff; /* Blue button color */
            border-color: #007bff; /* Blue border color */
            border-radius: 4px; /* Rounded corners for the button */
        }
        .btn-primary:hover {
            background-color: #0056b3; /* Darker shade of blue on hover */
            border-color: #004085; /* Darker border color on hover */
        }
        .form-group label {
            color: #f8f9fa; /* Light color for labels */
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
        <h2 class="form-title">Update Raw Material</h2>
        <form action="updateRawPage" method="post">
            <div class="form-group">
                <label for="materialID">Material ID</label>
                <input type="text" class="form-control" id="materialID" name="rid" placeholder="Enter material ID" required>
            </div>
            <div class="form-group">
                <label for="additionalQuantity">Additional Quantity</label>
                <input type="number" class="form-control" id="additionalQuantity" name="addquantity" placeholder="Enter additional quantity" required>
            </div>
            <div class="form-group">
                <label for="unit">Unit</label>
                <select class="form-control" id="unit" name="unit" required>
                    <option value="pcs">Pcs</option>
                    <option value="litre">Litre</option>
                    <option value="kg">Kg</option>
                </select>
            </div>
            <button type="submit" class="btn btn-primary btn-block">Update Material</button> <!-- Full-width button -->
        </form>
    </div>
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
