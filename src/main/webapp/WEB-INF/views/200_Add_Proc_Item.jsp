<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Processed Item</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            background-image: url('https://www.reboundynamics.com/wp-content/uploads/2022/12/digital%20inventory%20management.jpg'); /* Background image */
            background-size: cover; /* Cover the entire screen */
            background-position: center;
            margin: 0;
            padding: 0;
            color: #000; /* Black text color for body */
        }
        .container {
            max-width: 500px; /* Increased size of the container */
            margin: 50px auto; /* Center container horizontally and add space from the top */
            padding: 20px;
            background: rgba(255, 255, 204, 0.8); /* Transparent light yellow background */
            border-radius: 15px; /* Rounded corners */
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.3); /* Enhanced box shadow */
            position: relative; /* To position the button correctly */
        }
        .form-title {
            margin-bottom: 20px;
            color: #000; /* Black color for the title */
            text-align: center; /* Center the title */
            font-size: 28px; /* Increased font size */
            font-weight: bold;
        }
        .form-group label {
            font-weight: bold; /* Bold labels */
            color: #000; /* Black color for labels */
        }
        .form-control {
            border-radius: 10px; /* More rounded corners for inputs */
            box-shadow: inset 0 2px 5px rgba(0, 0, 0, 0.1); /* Subtle inner shadow */
            margin-bottom: 15px; /* Space between fields */
            color: #000; /* Black color for input text */
        }
        .btn-primary {
            background-color: #000; /* Black button color */
            border: none;
            border-radius: 10px; /* Rounded corners */
            padding: 12px 24px; /* Extra padding */
            font-size: 18px; /* Increased font size */
            transition: background-color 0.3s, transform 0.3s; /* Smooth transition */
            color: #fff; /* White text color for button */
        }
        .btn-primary:hover {
            background-color: #333; /* Darker black on hover */
            transform: scale(1.05); /* Subtle scaling effect */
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
            transition: background-color 0.3s;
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
        <h2 class="form-title">Add Processed Item</h2>
        
        <form action="addProItem" method="post">
            <div class="form-group">
                <label for="materialName">Name</label>
                <input type="text" class="form-control" id="materialName" name="pname" placeholder="Enter material name" required>
            </div>
            <div class="form-group">
                <label for="quantity">Quantity</label>
                <input type="number" class="form-control" id="quantity" name="pquantity" placeholder="Enter quantity" required>
            </div>
            <div class="form-group">
                <label for="unit">Unit</label>
                <select class="form-control" id="unit" name="punit" required>
                    <option value="pcs">Pcs</option>
                    <option value="litre">Litre</option>
                    <option value="kg">Kg</option>
                </select>
            </div>
            <div class="form-group">
                <label for="costPerUnit">Cost per Unit</label>
                <input type="number" class="form-control" id="costPerUnit" name="pcost" placeholder="Enter cost per unit" step="0.01" required>
            </div>
            <div class="text-center"> <!-- Center the button -->
                <button type="submit" class="btn btn-primary">Add Items</button>
            </div>
        </form>
    </div>
</body>
</html>
