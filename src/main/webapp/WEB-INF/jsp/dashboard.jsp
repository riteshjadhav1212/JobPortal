<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Student Dashboard</title>
  <style>
    /* ===== MacOS Base Look ===== */
    body {
      margin: 0;
      font-family: -apple-system, BlinkMacSystemFont, "SF Pro Display", "Helvetica Neue", Arial, sans-serif;
      background-color: #f5f5f7;
      height: 100vh;
      display: flex;
      flex-direction: column;
    }

    /* ===== Navigation Bar ===== */
    nav {
      background-color: #ffffff;
      border-radius: 0 0 15px 15px;
      box-shadow: 0 4px 10px rgba(0, 0, 0, 0.08);
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 15px 40px;
      position: sticky;
      top: 0;
      z-index: 10;
    }

    .logo {
      font-weight: 600;
      color: #1d1d1f;
      font-size: 1.3rem;
      letter-spacing: 0.5px;
    }

    .nav-links {
      display: flex;
      gap: 20px;
    }

    .nav-links button {
      background-color: #e9e9eb;
      border: none;
      border-radius: 10px;
      padding: 10px 18px;
      font-size: 15px;
      font-weight: 500;
      color: #1d1d1f;
      cursor: pointer;
      transition: all 0.3s ease;
    }

    .nav-links button:hover {
      background-color: #0071e3;
      color: white;
      box-shadow: 0 4px 12px rgba(0, 113, 227, 0.3);
      transform: translateY(-2px);
    }

    /* ===== Main Dashboard Content ===== */
    .content {
      flex: 1;
      display: flex;
      justify-content: center;
      align-items: center;
      flex-direction: column;
      text-align: center;
    }

    .content h1 {
      font-size: 2rem;
      color: #1d1d1f;
      margin-bottom: 10px;
    }

    .content p {
      color: #6e6e73;
      font-size: 1rem;
    }

    /* ===== Footer ===== */
    footer {
      text-align: center;
      padding: 15px;
      color: #86868b;
      font-size: 13px;
      border-top: 1px solid #e0e0e0;
    }
  </style>
</head>
<body>

  <nav>
    <div class="logo">🎓 COODING SEKHO</div>
    <div class="nav-links">
      <a href="addstudentPage"><button>Add</button></a>
      <button>Update</button>
      <button>Delete</button>
      <button>View</button>
    </div>
  </nav>

  <div class="content">
    <h1>Welcome to Cooding Sekho</h1>
    <p>You Greate JurnY Has Been Start</p>
  </div>

  <footer> 2025 <span>DevlopedBy</span>. Ritesh Jadhav</footer>

</body>
</html>
