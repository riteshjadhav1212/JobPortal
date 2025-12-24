<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Student - Mac Style</title>
    <style>
        body {
            margin: 0;
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
            background: #f5f5f5;
        }

        /* Header */
        header {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(8px);
            -webkit-backdrop-filter: blur(8px);
            padding: 12px 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            position: sticky;
            top: 0;
            z-index: 100;
        }

        header h1 {
            margin: 0;
            font-size: 18px;
            color: #333;
        }

        .header-buttons button {
            background: #1e90ff;
            border: none;
            color: #fff;
            padding: 6px 12px;
            margin-left: 8px;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 500;
            font-size: 14px;
            transition: background 0.3s ease;
        }

        .header-buttons button:hover {
            background: #1c7ed6;
        }

        /* Footer */
        footer {
            background: rgba(255, 255, 255, 0.8);
            backdrop-filter: blur(8px);
            -webkit-backdrop-filter: blur(8px);
            padding: 12px 25px;
            text-align: center;
            color: #555;
            position: fixed;
            width: 100%;
            bottom: 0;
            box-shadow: 0 -2px 5px rgba(0,0,0,0.1);
            font-size: 14px;
        }

        /* Form Container - smaller */
        .form-container {
            background: rgba(255, 255, 255, 0.25);
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
            padding: 25px 20px;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            width: 320px;
            margin: 80px auto 100px auto;
            transition: transform 0.3s ease;
        }

        .form-container:hover {
            transform: translateY(-3px);
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
            font-weight: 600;
            font-size: 20px;
        }

        label {
            display: block;
            margin-bottom: 6px;
            color: #333;
            font-weight: 500;
            font-size: 14px;
        }

        input[type="text"], input[type="email"], input[type="number"] {
            width: 100%;
            padding: 8px 12px;
            margin-bottom: 15px;
            border: none;
            border-radius: 10px;
            background: rgba(255,255,255,0.8);
            color: #333;
            font-size: 13px;
            outline: none;
            transition: background 0.3s ease;
        }

        input[type="text"]:focus,
        input[type="email"]:focus,
        input[type="number"]:focus {
            background: rgba(255,255,255,1);
        }

        input[type="submit"] {
            width: 100%;
            padding: 10px;
            background: #1e90ff;
            border: none;
            border-radius: 10px;
            color: white;
            font-weight: 600;
            font-size: 15px;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        input[type="submit"]:hover {
            background: #1c7ed6;
        }

    </style>
</head>
<body>

    <!-- Header -->
    <header>
        <h1>Add Student</h1>
        <div class="header-buttons">
            <button onclick="dashboard">Back</button>
            <button onclick="window.location.href='logout.jsp'">Logout</button>
        </div>
    </header>

    <!-- Form -->
    <div class="form-container">
        <h2>Add Student</h2>
        <form action="addStudent" method="post">
            <label for="fullName">Full Name:</label>
            <input type="text" id="fullName" name="fullName" required>

            <label for="email">Email:</label>
            <input type="text" id="emailId" name="emailId" required>
            
            <label for="course">Course:</label>
            <input type="text" id="course" name="course" required>

            <label for="contactNo">contactNo:</label>
            <input type="text" id="phone" name="contactNo" required>

            <label for="age">education</label>
            <input type="text" id="age" name="education" required>

            

            <input type="submit" value="Add Student">
        </form>
    </div>

    <!-- Footer -->
    <footer>
        &copy; 2025 My School. All rights reserved.
    </footer>

</body>
</html>
