<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ファミリーダッシュボード</title>
<style>
  body {
    margin: 0;
    height: 100vh;
    font-family: sans-serif;
    color: #ffffff;
    background: linear-gradient(135deg, #2b5876, #4e4376);
  }
  .dashboard {
    display: grid;
    grid-template-columns: 1fr 1fr;
    grid-template-rows: 40% 60%;
    height: 100vh;
    padding: 24px;
    box-sizing: border-box;
    gap: 16px;
  }
  .panel {
    background: rgba(255, 255, 255, 0.12);
    border-radius: 16px;
    padding: 20px;
  }
  .clock {
    font-size: 96px;
    font-weight: bold;
  }
  .calendar {
    background: rgba(255, 255, 255, 0.88);
    color: #222222;
  }
  h2 {
    margin-top: 0;
  }
</style>
</head>
<body>
  <div class="dashboard">
    <section class="panel">
      <div class="clock" id="clock">--:--</div>
    </section>
    <section class="panel">
      <h2>天気</h2>
      <p>ここに天気を表示します</p>
    </section>
    <section class="panel calendar">
      <h2>カレンダー</h2>
      <p>ここに月間カレンダーを表示します</p>
    </section>
    <section class="panel">
      <h2>写真</h2>
      <p>ここに写真を表示します</p>
    </section>
  </div>
  <script>
    function updateClock() {
      const now = new Date();
      const hours = String(now.getHours()).padStart(2, "0");
      const minutes = String(now.getMinutes()).padStart(2, "0");
      document.getElementById("clock").textContent = hours + ":" + minutes;
    }
    updateClock();
    setInterval(updateClock, 1000);
  </script>
</body>
</html>