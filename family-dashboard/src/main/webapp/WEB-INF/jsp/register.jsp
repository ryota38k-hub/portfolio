<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>利用者登録</title>
</head>
<body>
  <h1>利用者登録</h1>
  <p style="color: red;">${error}</p>
  <form action="${pageContext.request.contextPath}/register" method="post">
    <p>名前：<input type="text" name="name"></p>
    <p>ログインID：<input type="text" name="loginId"></p>
    <p>パスワード：<input type="password" name="password"></p>
    <button type="submit">登録する</button>
  </form>
  <p><a href="${pageContext.request.contextPath}/login">ログイン画面へ</a></p>
</body>
</html>