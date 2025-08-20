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
        }
        
        .container {
            width: 100%;
            max-width: 400px; /* Decreased width for a smaller form box */
            background-color: rgba(0, 0, 0, 0.7); /* Transparent black background */
            padding: 20px; /* Adjusted padding for smaller form */
            border-radius: 10px; /* Rounded corners */
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.5);
        }
        
        .form-title {
            margin-bottom: 20px;
            text-align: center; /* Center the title */
            color: #fff; /* White color for better readability on dark background */
        }
        
        .form-group label {
            font-weight: bold; /* Make label text bold */
            color: #fff; /* White color for better readability on dark background */
        }
        
        .btn-primary {
            background-color: #28a745; /* Green color for primary button */
            border: none;
            padding: 10px 20px;
            font-size: 16px;
            border-radius: 5px; /* Rounded corners for button */
            transition: background-color 0.3s;
            color: white; /* White text color */
            display: block;
            margin: 20px auto; /* Center button horizontally */
        }
        
        .btn-primary:hover {
            background-color: #218838; /* Darker green on hover */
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
        <h2 class="form-title">Update Processed Item</h2>
        <form action="updateProItem" method="post">
            <div class="form-group">
                <label for="materialID">Item ID</label>
                <input type="text" class="form-control" id="materialID" name="pid" placeholder="Enter material ID" required>
            </div>
            <div class="form-group">
                <label for="additionalQuantity">Additional Quantity</label>
                <input type="number" class="form-control" id="additionalQuantity" name="addquantity" placeholder="Enter additional quantity" required>
            </div>
            <div class="form-group">
                <label for="unit">Unit</label>
                <select class="form-control" id="unit" name="punit" required>
                    <option value="pcs">Pcs</option>
                    <option value="litre">Litre</option>
                    <option value="kg">Kg</option>
                </select>
            </div>
            <button type="submit" class="btn btn-primary">Update Material</button>
        </form>
    </div>
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
