<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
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
	grid-template-rows: 2fr 3fr;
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

.calendar-arrow {
	color: #222222;
	font-size: 24px;
	text-decoration: none;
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
	border: 3px solid transparent;
	border-radius: 8px;
	background: rgba(0, 0, 0, 0.05);
	box-sizing: border-box;
	min-width: 0;
}

.other-month {
	opacity: 0.35;
}

.today {
	border-color: #2b5876;
	font-weight: bold;
}

.event-title{
    font-size: 0.8em;
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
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
				<a class="calendar-arrow"
					href="/?year=${previousYear}&month=${previousMonth}">＜</a>
				<h2>${displayYear}年${displayMonth}月</h2>
				<a class="calendar-arrow"
					href="/?year=${nextYear}&month=${nextMonth}">＞</a>
			</div>
			<div class="calendar-grid">
				<div class="weekday">日</div>
				<div class="weekday">月</div>
				<div class="weekday">火</div>
				<div class="weekday">水</div>
				<div class="weekday">木</div>
				<div class="weekday">金</div>
				<div class="weekday">土</div>
				<c:forEach var="day" items="${calendarDays}">
					<div
						class="day ${day.currentMonth ? '' : 'other-month'} ${day.today ? 'today' : ''}">
						${day.date.dayOfMonth}
						<c:forEach var="event" items="${day.events }">
							<div class="event-title">
								<c:out value="${event.title }" />
							</div>
						</c:forEach>
					</div>
				</c:forEach>
			</div>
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
			document.getElementById("clock").textContent = hours + ":"
					+ minutes;
		}
		updateClock();
		setInterval(updateClock, 1000);
	</script>
</body>
</html>