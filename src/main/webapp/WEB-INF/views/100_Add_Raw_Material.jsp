<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Raw Material</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
   
    <style>
        html, body {
            height: 100%; /* Ensure the body takes full height */
            margin: 0; /* Remove default margin */
        }
        body {
            background-image: url('https://images.pexels.com/photos/4033165/pexels-photo-4033165.jpeg?auto=compress&cs=tinysrgb&w=600'); /* Replace with your background image URL */
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            color: #fff; /* Text color for better readability on dark background */
            display: flex;
            align-items: center; /* Center vertically */
            justify-content: center; /* Center horizontally */
        }
        .container {
            max-width: 500px; /* Decrease form box size */
            background-color: rgba(0, 0, 0, 0.7); /* Semi-transparent background for the form */
            padding: 50px;
            border-radius: 8px;
        }
        .form-title {
            margin-bottom: 20px;
            color: #f8f9fa; /* Light color for the title */
            text-align: center; /* Center title */
        }
        .form-control {
            border-radius: 4px;
        }
        .btn-primary {
            background-color: red; /* Customize button color */
            border-color: #007bff;
            border-radius: 4px;
        }
        .btn-primary:hover {
            background-color: #0056b3;
            border-color: #004085;
        }
        .form-group label {
            color: #f8f9fa; /* Label color */
        }
        .btn-container {
            display: flex;
            justify-content: center; /* Center button horizontally */
            margin-top: 20px;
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
        <h2 class="form-title">Add Raw Material</h2>
        <form action="addRawPage" method="post">
            <div class="form-group">
                <label for="materialID">Material ID</label>
                <input type="text" class="form-control" id="materialID" name="rid" placeholder="Enter material ID" required>
            </div>
            <div class="form-group">
                <label for="materialName">Material Name</label>
                <input type="text" class="form-control" id="materialName" name="rname" placeholder="Enter material name" required>
            </div>
            <div class="form-group">
                <label for="quantity">Quantity</label>
                <input type="number" class="form-control" id="quantity" name="rquantity" placeholder="Enter quantity" required>
            </div>
            <div class="form-group">
                <label for="unit">Unit</label>
                <select class="form-control" id="unit" name="runit" required>
                    <option value="pcs">Pcs</option>
                    <option value="litre">Litre</option>
                    <option value="kg">Kg</option>
                </select>
            </div>
            <div class="form-group">
                <label for="costPerUnit">Cost per Unit</label>
                <input type="number" class="form-control" id="costPerUnit" name="rcost" placeholder="Enter cost per unit" step="0.01" required>
            </div>
            <div class="btn-container">
                <button type="submit" class="btn btn-primary">Add Material</button>
            </div>
        </form>
    </div>
</body>
</html>
