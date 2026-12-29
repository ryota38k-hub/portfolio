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
	grid-template-rows: minmax(0, 1.1fr)minmax(0, 2.9fr);
	height: 100vh;
	padding: 10px;
	box-sizing: border-box;
	gap: 8px;
}

.panel {
	background: rgba(255, 255, 255, 0.12);
	border-radius: 16px;
	padding: 20px;
	min-height: 0;
}

.clock {
	font-size: min(10.5vw,22vh);
	font-weight: bold;
	line-height: 1;
	whire-space: nowrap;
	font-variant-numeric: tablar-nums;
	height: 100%;
	display: flex;
	align-items: center;
}

.calendar {
	background: rgba(255, 255, 255, 0.88);
	color: #222222;
	display: flex;
	flex-direction: column;
	min-height: 0;
	padding: 4px 16px;
}

.calendar-header {
	display: flex;
	align-items: center;
	gap: 12px;
}

.calendar-header h2 {
	margin: 0;
}

.add-event{
    margin-left: auto;
    padding: 0 16px;
    font-size: 1.5em;
    line-height: 1;
    color: inherit;
    text-decoration: none;
}

.calendar-arrow {
	color: #222222;
	font-size: 24px;
	text-decoration: none;
}

.calendar-grid {
	display: grid;
	grid-template-columns: repeat(7, 1fr);
	grid-template-rows: auto repeat(6,minmax(0,1fr));
	gap: 1px;
	margin-top: 2px;
	text-align: center;
	flex: 1;
	min-height: 0;
}

.calendar-thader h2{
    margin: 0;
    line-height: 1.2;
}

.weekday {
	font-weight: bold;
	line-height: 1.2;
}

.day {
	min-height: 0px;
	padding: 0px;
	border: 3px solid transparent;
	border-radius: 8px;
	background: rgba(0, 0, 0, 0.05);
	box-sizing: border-box;
	min-width: 0;
	overflow: hidden;
	line-height: 1.1;
}

.other-month {
	opacity: 0.35;
}

.today {
	border-color: #2b5876;
	font-weight: bold;
}

.event-title {
	font-size: 0.75em;
	line-height: 1.1;
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis;
	border: 2px solid #9e9e9e;
	border-radius: 6px;
	padding: 0 4px;
	margin: 1px 0;
}

.event-title a {
    color: inherit;
    text-decoration: none;
}

.date-link{
    display: block;
    color: inherit;
    text-decoration: none;
}

.event-more{
    font-size: 0.75em;
    line-height: 1.1;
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
				<a class="add-event"href="/events/new">+</a>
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
						<a class="date-link" href="/events/new?date=${day.date}">${day.date.dayOfMonth}</a>
						<c:forEach var="event" items="${day.events }" end="1">
							<div class="event-title" style="border-color: ${event.categoryColor}">
								<a href="/events/detail?id=${event.id }&year=${displayYear}&month=${displayMonth}"><c:out value="${event.title }" /></a>
							</div>
						</c:forEach>
						<c:if test="${day.otherCount > 0 }">
							<div class="event-more">他${day.otherCount }件</div>
						</c:if>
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
			const seconds = String(now.getSeconds()).padStart(2, "0");
			document.getElementById("clock").textContent = hours + ":"
					+ minutes + ":" + seconds;
		}
		updateClock();
		setInterval(updateClock, 1000);
	</script>
</body>
</html>