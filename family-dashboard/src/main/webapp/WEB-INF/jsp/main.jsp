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
  .calendar-header {
    display: flex;
    align-items: center;
    gap: 12px;
  }
  .calendar-header h2 {
    margin: 0;
  }
  .calendar-grid {
    display: grid;
    grid-template-columns: repeat(7, 1fr);
    gap: 4px;
    margin-top: 12px;
    text-align: center;
  }
  .weekday {
    font-weight: bold;
  }
  .day {
    min-height: 42px;
    padding: 4px;
    border-radius: 8px;
    background: rgba(0, 0, 0, 0.05);
  }
  .today {
    background: #2b5876;
    color: #ffffff;
    font-weight: bold;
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
      <div class="calendar-header">
        <button type="button" id="prevMonth">＜</button>
        <h2 id="calendarTitle"></h2>
        <button type="button" id="nextMonth">＞</button>
      </div>
      <div class="calendar-grid" id="calendarGrid"></div>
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

    const today = new Date();
    let displayYear = today.getFullYear();
    let displayMonth = today.getMonth();

    function drawCalendar() {
      document.getElementById("calendarTitle").textContent =
        displayYear + "年" + (displayMonth + 1) + "月";

      const grid = document.getElementById("calendarGrid");
      grid.innerHTML = "";

      ["日", "月", "火", "水", "木", "金", "土"].forEach(function(day) {
        const cell = document.createElement("div");
        cell.className = "weekday";
        cell.textContent = day;
        grid.appendChild(cell);
      });

      const firstDay = new Date(displayYear, displayMonth, 1).getDay();
      const lastDate = new Date(displayYear, displayMonth + 1, 0).getDate();

      for (let i = 0; i < firstDay; i++) {
        grid.appendChild(document.createElement("div"));
      }

      for (let date = 1; date <= lastDate; date++) {
        const cell = document.createElement("div");
        cell.className = "day";
        cell.textContent = date;
        if (displayYear === today.getFullYear()
            && displayMonth === today.getMonth()
            && date === today.getDate()) {
          cell.classList.add("today");
        }
        grid.appendChild(cell);
      }
    }

    document.getElementById("prevMonth").addEventListener("click", function() {
      displayMonth--;
      if (displayMonth < 0) {
        displayMonth = 11;
        displayYear--;
      }
      drawCalendar();
    });

    document.getElementById("nextMonth").addEventListener("click", function() {
      displayMonth++;
      if (displayMonth > 11) {
        displayMonth = 0;
        displayYear++;
      }
      drawCalendar();
    });

    drawCalendar();
  </script>
</body>
</html>