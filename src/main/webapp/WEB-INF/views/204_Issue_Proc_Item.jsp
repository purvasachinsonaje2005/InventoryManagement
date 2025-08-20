<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Issue Processed Item</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        .container
        {
            max-width: 600px;
            margin-top: 20px;
        }
        .form-title
         {
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2 class="form-title">Issue Processed Item</h2>
        <form action="issueNewProcessed" method="post">
        
        <div class="form-group">
                <label for="pId">Item ID</label>
                <input type="text" class="form-control" id="pId" name="ipid" placeholder="Enter Issued Processed Item ID" required>
            </div>
            
            <div class="form-group">
                <label for="processId">Process ID</label>
                <input type="text" class="form-control" id="processId" name="pid" placeholder="Enter process ID" required>
            </div>
            <div class="form-group">
                <label for="processName">Process Name</label>
                <input type="text" class="form-control" id="processName" name="pname" placeholder="Enter process name" required>
            </div>
            <div class="form-group">
                <label for="issuerName">Issuer Name</label>
                <input type="text" class="form-control" id="issuerName" name="ipname" placeholder="Enter issuer's name" required>
            </div>
            <div class="form-group">
                <label for="quantity">Quantity</label>
                <input type="number" class="form-control" id="quantity" name="ipquantity" placeholder="Enter quantity" required>
            </div>
            <div class="form-group">
                <label for="issueDate">Issue Date</label>
                <input type="date" class="form-control" id="issueDate" name="pdate" required>
            </div>
            <div class="form-group">
                <label for="issueTime">Issue Time</label>
                <input type="time" class="form-control" id="issueTime" name="ptime" required>
            </div>
            <button type="submit" class="btn btn-primary">Issue Material</button>
        </form>
    </div>
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>