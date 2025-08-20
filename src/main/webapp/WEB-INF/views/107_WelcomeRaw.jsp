<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Welcome</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-image: url('https://images.pexels.com/photos/4033165/pexels-photo-4033165.jpeg?auto=compress&cs=tinysrgb&w=600'); /* Background image URL */
            background-size: cover; /* Cover the entire screen */
            background-position: center;
            margin: 0;
            padding: 0;
            color: #fff; /* White text color for better readability */
        }
        .page-heading {
            text-align: center;
            font-size: 48px;
            font-weight: bold;
            color: #fff;
            background: linear-gradient(90deg, #007BFF, #00BFFF); /* Gradient background */
            -webkit-background-clip: text;
            background-clip: text;
            text-shadow: 2px 2px 5px rgba(0, 0, 0, 0.7); /* Shadow for depth */
            margin: 40px 0; /* Space around the heading */
            text-transform: uppercase;
            letter-spacing: 2px; /* Spacing between letters */
            font-family: 'Courier New', Courier, monospace; /* Unique font style */
        }
        .container {
            max-width: 400px; /* Decreased width of the menu box */
            margin: 0 auto; /* Center the container */
            background-color: rgba(255, 255, 255, 0.3); /* Transparent white color */
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.3);
            text-align: center;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px; /* Adds space between the table and container */
        }
        th, td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }
        th {
            color: black;
            text-transform: uppercase;
            font-size: 30px;
        }
        td a {
            display: block;
            padding: 10px;
            margin: 10px 0;
            background-color: black; /* Button color */
            color: #fff;
            text-decoration: none;
            border-radius: 5px;
            transition: background-color 0.3s, transform 0.3s;
        }
        td a:hover {
            background-color: #2C6A2C; /* Darker green on hover */
            transform: scale(1.05); /* Subtle pop-up effect */
        }
        td a i {
            margin-right: 10px;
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
    <div class="page-heading">Raw Materials</div>
    <div class="container">
        <table>
            <thead>
                <tr>
                    <th>MENU</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td><a href="addRaw">Add Raw Material</a></td>
                </tr>
                <tr>
                    <td><a href="viewRaw">View All Raw Material</a></td>
                </tr>
                <tr>
                    <td><a href="updRaw">Update Raw Material</a></td>
                </tr>
                <tr>
                    <td><a href="issueRaw">Issue Raw Material</a></td>
                </tr>
                <tr>
                    <td><a href="viewIssueRaw">View All Issued Raw Material</a></td>
                </tr>
                <tr>
                    <td><a href="showUnavRaw">View Unavailable Raw Material</a></td>
                </tr>
            </tbody>
        </table>
    </div>
</body>
</html>
