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
  <button type="submit">保存</button>
</form>

</body>
</html>