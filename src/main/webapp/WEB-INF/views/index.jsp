<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<meta name="description" content="Admin login page for Inventory Management system">
<title>Inventory Management</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        margin: 0;
        padding: 0;
        background: url('https://images.pexels.com/photos/8287393/pexels-photo-8287393.jpeg?auto=compress&cs=tinysrgb&w=600') no-repeat center center fixed;
        background-size: cover;
        color: #000;
        display: flex;
        flex-direction: column;
        justify-content: center;
        align-items: center;
        height: 100vh;
        text-align: center;
    }

    h1 {
        font-size: 48px; /* Adjusted font size */
        font-weight: bold;
        color: transparent;
        background: linear-gradient(135deg, #ffffff, #ffffff); /* Changed gradient to white */
        background-clip: text;
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        margin: 0;
        padding: 10px;
        text-align: center;
        width: 100%;
        max-width: 1000px; /* Adjusted max width */
        box-sizing: border-box;
        position: relative;
    }

    h1::before {
        content: 'Inventory Management';
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: url('https://www.transparenttextures.com/patterns/black-linen.png');
        background-size: cover;
        z-index: -1;
        opacity: 0.5;
        animation: pulse 2s infinite;
    }

    @keyframes pulse {
        0% {
            transform: scale(1);
            opacity: 0.5;
        }
        50% {
            transform: scale(1.05);
            opacity: 0.7;
        }
        100% {
            transform: scale(1);
            opacity: 0.5;
        }
    }

    .login-container {
        width: 90%;
        max-width: 350px; /* Adjusted maximum width */
        background: rgba(0, 0, 0, 0.7);
        padding: 20px; /* Increased padding */
        border-radius: 10px;
        box-shadow: 0 0 15px rgba(0, 0, 0, 0.3);
        position: relative;
        z-index: 1;
        display: flex;
        flex-direction: column;
        gap: 15px; /* Reduced gap between form elements */
        margin-top: 20px;
    }

    h3 {
        font-size: 24px; /* Adjusted font size */
        font-weight: bold;
        color: #fff;
        margin: 0;
        text-align: center; /* Centered the heading */
    }

    input[type="email"], input[type="password"] {
        width: 100%; /* Full width */
        padding: 10px; /* Adjusted padding */
        border: 1px solid #ccc;
        border-radius: 5px;
        background: #fff;
        font-size: 14px; /* Adjusted font size */
        box-sizing: border-box; /* Include padding in width calculation */
    }

    input[type="submit"] {
        padding: 10px;
        background: #007bff; /* Changed background color to blue */
        color: #fff;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        font-size: 14px; /* Adjusted font size */
        font-weight: bold;
        width: 100%; /* Full width for the submit button */
    }

    input[type="submit"]:hover {
        background: #0056b3; /* Changed hover color to a darker blue */
    }

    /* Responsive design */
    @media (max-width: 600px) {
        h1 {
            font-size: 24px;
            padding: 10px;
        }

        h3 {
            font-size: 20px;
        }

        .login-container {
            padding: 15px;
            margin-top: 30px;
        }

        input[type="submit"] {
            font-size: 12px; /* Further reduced font size */
        }
    }
</style>
</head>
<body>

    <h1>Inventory Management</h1>
    <div class="login-container">
        <h3>Admin Login</h3>
        <form action="loginAdmin" method="post">
            <input type="email" name="email" placeholder="Enter Email" aria-label="Email" aria-required="true" required>
            <input type="password" name="password" placeholder="Enter Password" aria-label="Password" aria-required="true" required>
            <input type="submit" value="Login">
        </form>
    </div>

</body>
</html>
