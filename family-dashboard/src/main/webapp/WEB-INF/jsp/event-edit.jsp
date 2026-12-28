<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>予定を編集</title>
</head>
<body>
<h1>予定を編集</h1>
<p>${error}</p>
<form action="/events/edit" method="post">
  <input type="hidden" name="id" value="${event.id}">
  <p>
    <label>タイトル<br>
      <input type="text" name="title" value="<c:out value='${event.title}'/>">
    </label>
  </p>
  <p>
    <label>日付<br>
      <input type="date" name="eventDate" value="${event.eventDate}">
    </label>
  </p>
  <p>
    <label>
      <input type="checkbox" id="allDay" <c:if test="${event.startTime == null && event.endTime == null}">checked</c:if>> 終日
    </label>
  </p>
  <p>
    <label>開始時刻<br>
      <input type="time" id="startTime" name="startTime" value="${event.startTime}">
    </label>
  </p>
  <p>
    <label>終了時刻<br>
      <input type="time" id="endTime" name="endTime" value="${event.endTime}">
    </label>
  </p>
  <button type="submit">保存</button>
</form>

<form action="/events/delete" method="post" onsubmit="return confirm('この予定を削除しますか？');">
  <input type="hidden" name="id" value="${event.id}">
  <button type="submit">この予定を削除</button>
</form>

<script>
  const allDay = document.getElementById("allDay");
  const startTime = document.getElementById("startTime");
  const endTime = document.getElementById("endTime");

  allDay.addEventListener("change",function(){
	  startTime.disabled = allDay.checked;
	  endTime.disabled = allDay.checked;
	  });
  
  startTime.disabled = allDay.checked;
  endTime.disabled = allDay.checked;
  
</script>

</body>
</html>