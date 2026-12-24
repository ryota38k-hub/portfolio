<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<title>予定詳細</title>
</head>
<body>
<h1><c:out value="${event.title }" /></h1>
<p>${event.eventDate.year }年${event.eventDate.monthValue }月${event.eventDate.dayOfMonth }日</p>
<p><a href="/"?year=${backYear}&month=${backMonth }">カレンダーへ戻る</a></p>
</body>
</html>