<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>予定を登録</title>
</head>
<body>
<h1>予定を登録</h1>
<p>${error}</p>
<form action="/events" method="post">
  <p>
    <label>タイトル<br>
      <input type="text" name="title">
    </label>
  </p>
  <p>
    <label>日付<br>
      <input type="date" name="eventDate" value="${initialDate}">
    </label>
  </p>
  <p>
    <label>
      <input type="checkbox" id="allDay"> 終日
    </label>
  </p>
  <p>
    <label>開始時刻<br>
      <input type="time" id="startTime" name="startTime" >
    </label>
  </p>
  <p>
    <label>終了時刻<br>
      <input type="time" id="endTime" name="endTime">
    </label>
  </p>
  <button type="submit">保存</button>
</form>

<script>
  const allDay = document.getElementById("allDay");
  const startTime = document.getElementById("startTime");
  const endTime = document.getElementById("endTime");

  allDay.addEventListener("change",function(){
	  startTime.disabled = allDay.checked;
	  endTime.disabled = allDay.checked;
	  });
</script>

</body>
</html>