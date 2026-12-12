<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ログイン</title>
</head>
<body>
	<h1>ログイン</h1>
	<p style="color: red;">${error}</p>
	<form action="${pageContext.request.contextPath}/login" method="post">
		<p>
			ログインID：<input type="text" name="loginId">
		</p>
		<p>
			パスワード：<input type="password" name="password">
		</p>
		<button type="submit">ログイン</button>
	</form>
	<p>
		<a href="${pageContext.request.contextPath}/register">利用者登録へ</a>
	</p>
</body>
</html>