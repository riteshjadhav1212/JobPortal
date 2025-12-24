<html>
<head>
  <meta charset="UTF-8">
  <title>RJ CODING INSTITUDE</title>
  <style>
 
    body {
      margin: 0;
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
      background: linear-gradient(135deg, #e8ecf1, #f4f6f8);
      color: #333;
      display: flex;
      flex-direction: column;
      min-height: 100vh;
    }
    header {
      position: sticky;
      top: 0;
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 12px 40px;
      background: rgba(255, 255, 255, 0.6);
      backdrop-filter: blur(12px);
      box-shadow: 0 2px 6px rgba(0, 0, 0, 0.08);
      border-bottom: 1px solid rgba(255, 255, 255, 0.3);
      z-index: 1000;
    }

   
    .logo {
      font-size: 1.4rem;
      font-weight: 600;
      letter-spacing: 0.5px;
      color: #333;
    }

  
    .nav-buttons {
      display: flex;
      gap: 16px;
    }

    .nav-buttons a {
      text-decoration: none;
      padding: 8px 20px;
      border-radius: 20px;
      font-weight: 500;
      color: #333;
      background: rgba(255, 255, 255, 0.4);
      border: 1px solid rgba(200, 200, 200, 0.5);
      transition: all 0.3s ease;
    }

    .nav-buttons a:hover {
      background: rgba(255, 255, 255, 0.8);
      transform: scale(1.05);
      box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
    }


    main {
      flex: 1;
      display: flex;
      justify-content: center;
      align-items: center;
      font-size: 1.3rem;
      color: #555;
      text-align: center;
      padding: 40px;
    }


    footer {
      background: rgba(255, 255, 255, 0.5);
      backdrop-filter: blur(10px);
      text-align: center;
      padding: 14px;
      font-size: 0.9rem;
      color: #666;
      border-top: 1px solid rgba(255, 255, 255, 0.3);
      box-shadow: 0 -2px 6px rgba(0, 0, 0, 0.08);
    }

    footer span {
      color: #333;
      font-weight: 500;
    }
  </style>
</head>
<body>

  <header>
    <div class="logo"> COODING SEKHO</div>
    <div class="nav-buttons">
      <a href="loginpage">Login</a>
      <a href="registerpage">Register</a>
    </div>
  </header>

  <main>
    <p>Welcome to your Coding Shekho Institude <br>Click <b>Login</b> or <b>Register</b> to continue.</p>
  </main>

  <footer>
    2025 <span>DevlopedBy</span>. Ritesh Jadhav
  </footer>

</body>
</html>
