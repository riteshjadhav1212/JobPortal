<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>Login - Student Dashboard</title>
  <style>
    /* --------- Base / Font --------- */
    :root{
      --blue-1: #0071e3;
      --blue-2: #0a84ff;
      --card-bg: rgba(255,255,255,0.26);
    }
    *{box-sizing:border-box}
    html,body{height:100%}
    body{
      margin:0;
      font-family: -apple-system, BlinkMacSystemFont, "SF Pro Display", "Helvetica Neue", Arial, sans-serif;
      display:flex;
      align-items:center;
      justify-content:center;
      background: linear-gradient(135deg, #d7d8dd 0%, #eef0f6 40%, #e6eefc 100%);
      overflow:hidden;
    }

    /* --------- animated background blobs --------- */
    .bg {
      position:fixed;
      inset:0;
      z-index:0;
      filter: blur(40px) saturate(120%);
      pointer-events:none;
      background:
        radial-gradient(800px 400px at 10% 10%, rgba(10,132,255,0.14), transparent 12%),
        radial-gradient(600px 300px at 90% 80%, rgba(5,150,120,0.10), transparent 10%),
        radial-gradient(500px 250px at 50% 60%, rgba(120,80,200,0.06), transparent 10%);
      animation: bgShift 10s linear infinite alternate;
    }
    @keyframes bgShift {
      from{transform: translateY(0) scale(1)}
      to{transform: translateY(-30px) scale(1.03)}
    }

    /* --------- Glassy card --------- */
    .login-card {
      position:relative;
      z-index:2;
      width: 320px;
      max-width: calc(100% - 40px);
      padding: 28px 26px;
      border-radius: 16px;
      background: var(--card-bg);
      border: 1px solid rgba(255,255,255,0.45);
      box-shadow: 0 12px 30px rgba(20,20,30,0.12), inset 0 1px 0 rgba(255,255,255,0.12);
      backdrop-filter: blur(14px) saturate(120%);
      -webkit-backdrop-filter: blur(14px) saturate(120%);
      animation: cardEntrance .6s cubic-bezier(.2,.9,.3,1), cardFloat 6s ease-in-out infinite;
      transform-origin:center;
    }

    /* entrance & slow float */
    @keyframes cardEntrance {
      from { opacity:0; transform: translateY(-18px) scale(.99) }
      to   { opacity:1; transform: translateY(0) scale(1) }
    }
    @keyframes cardFloat {
      0%   { transform: translateY(0) }
      50%  { transform: translateY(-6px) }
      100% { transform: translateY(0) }
    }

    h1{
      margin:0 0 6px 0;
      font-size:1.25rem;
      color:#0f1720;
      font-weight:600;
      letter-spacing:0.1px;
    }
    p.sub{
      margin:0 0 18px 0;
      color:#384047;
      font-size:0.92rem;
      opacity:.9;
    }

    /* --------- inputs with animated underline & focus --------- */
    .field {
      position:relative;
      margin-bottom:12px;
    }
    input[type="text"],
    input[type="password"]{
      width:100%;
      padding:11px 12px;
      border-radius:10px;
      border:none;
      background: linear-gradient(180deg, rgba(255,255,255,0.85), rgba(255,255,255,0.72));
      outline:none;
      font-size:15px;
      color:#111;
      transition: transform .18s ease, box-shadow .18s ease;
      box-shadow: 0 1px 0 rgba(14,14,16,0.03);
    }
    /* subtle scale on focus */
    input:focus{
      transform: translateY(-2px);
      box-shadow: 0 8px 20px rgba(8,70,160,0.12);
    }

    /* animated underline */
    .underline {
      position:absolute;
      left:12px;
      right:12px;
      bottom:6px;
      height:2px;
      border-radius:2px;
      background: linear-gradient(90deg, rgba(0,0,0,0.06), rgba(0,0,0,0.03));
      overflow:hidden;
    }
    .underline::after{
      content:"";
      position:absolute;
      left:0;
      top:0;
      bottom:0;
      width:0%;
      background: linear-gradient(90deg, var(--blue-1), var(--blue-2));
      transition: width .28s cubic-bezier(.2,.9,.3,1);
    }
    input:focus + .underline::after{ width:100%; }

    /* --------- login button (with hover + press animation) --------- */
    .btn {
      display:inline-block;
      width:100%;
      margin-top:12px;
      padding:12px 14px;
      border-radius:12px;
      border:none;
      font-size:15px;
      font-weight:600;
      color:white;
      cursor:pointer;
      background: linear-gradient(135deg, var(--blue-1), var(--blue-2));
      box-shadow: 0 8px 20px rgba(6,84,173,0.18);
      transition: transform .16s ease, box-shadow .16s ease, filter .16s;
    }
    .btn:hover{ transform: translateY(-3px); box-shadow: 0 12px 28px rgba(6,84,173,0.20) }
    .btn:active{ transform: translateY(0); filter:brightness(.96); box-shadow: 0 6px 16px rgba(6,84,173,0.14) }

    /* small link row */
    .links{ margin-top:12px; display:flex; justify-content:center; gap:14px; font-size:13px; color:#0b4ea6 }
    .links a{ color:inherit; text-decoration:none; opacity:.95 }
    .links a:hover{ text-decoration:underline; opacity:1 }

    /* --------- small top icon pulse --------- */
    .icon-wrap{
      width:54px;
      height:54px;
      border-radius:12px;
      margin:-48px auto 10px auto;
      display:flex;
      align-items:center;
      justify-content:center;
      background: linear-gradient(180deg, rgba(255,255,255,0.72), rgba(255,255,255,0.5));
      border:1px solid rgba(255,255,255,0.5);
      box-shadow:0 6px 18px rgba(8,30,80,0.08);
      backdrop-filter: blur(6px);
      animation: iconPulse 2.4s ease-in-out infinite;
    }
    @keyframes iconPulse {
      0%{ transform: scale(1) }
      50%{ transform: scale(1.06) }
      100%{ transform: scale(1) }
    }
    .icon {
      font-size:22px;
      color:var(--blue-2);
    }

    /* --------- responsive tweaks --------- */
    @media (max-width:380px){
      .login-card{ padding:22px; width:92% }
      .icon-wrap{ width:48px; height:48px; margin-top:-40px }
    }
  </style>
</head>
<body>

  <div class="bg" aria-hidden="true"></div>

  <div class="login-card" role="dialog" aria-labelledby="title">
    <div class="icon-wrap" aria-hidden="true"><div class="icon">🎓</div></div>

    <h1 id="title">Welcome</h1>
    <p class="sub">Sign in to your Student Dashboard</p>

    <form action="loginstd" method="post" onsubmit="/* replace with server logic */">
      <div class="field">
        <input type="text" name="emailId" placeholder="Username" required autocomplete="username">
        <div class="underline" aria-hidden="true"></div>
      </div>

      <div class="field">
        <input type="password" name="password" placeholder="Password" required autocomplete="current-password">
        <div class="underline" aria-hidden="true"></div>
      </div>

      <button class="btn" type="submit">Log in</button>
    </form>

    <div class="links">
      <a href="#">Forgot?</a>
      <a href="#">Help</a>
    </div>
  </div>

</body>
</html>
