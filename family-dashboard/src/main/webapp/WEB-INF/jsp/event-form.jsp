<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>予定を登録</title>

<style>
  .category-frame{
    display: inline-block;
    min-width: 80px;
    min-height: 1.4em;
    padding: 2px 8px;
    border: 2px solid #9e9e9e;
    border-radius: 6px;
    text-align: center;
    vertical-align: middle;
  }
  .category-choice{
    display: block;
    margin: 6px 0;
  }

</style>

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
  
  <fieldset>
    <legend>カテゴリ</legend>
    <label class="category-choice">
      <input type="radio" name="categoryId" value="0" checked>
      <span class="category-frame">カテゴリなし</span>  
    </label>
    <c:forEach var="category" items="${categories}">
      <label class="category-choice">
        <input type="radio" name="categoryId" value="${category.id}">
        <span class="category-frame" style="border-color: ${category.color}"><c:out value="${category.name}" /></span>
      </label>
    </c:forEach>
    
    <label class="category-choice">
      <input type="radio" name="categoryId" value="-1">
      新しいカテゴリを作る
    </label>
    <p>
      <label>新しいカテゴリ名(空でもよい)<br>
        <input type="text" name="newCategoryName">
      </label>
    </p>
    
    <p>新しいカテゴリの色</p>
    <label class="category-choice">
      <input type="radio" name="newCategoryColor" value="#e53935">
      <span class="category-frame" style="border-color: #e53935">赤</span>
    </label>
    <label class="category-choice">
      <input type="radio" name="newCategoryColor" value="#1e88e5" checked>
      <span class="category-frame" style="border-color: #1e88e5">青</span>
    </label>
    <label class="category-choice">
      <input type="radio" name="newCategoryColor" value="#43a047">
      <span class="category-frame" style="border-color: #43a047">緑</span>
    </label>
    <label class="category-choice">
      <input type="radio" name="newCategoryColor" value="#fdd835">
      <span class="category-frame" style="border-color: #fdd835">黄</span>
    </label>
    <label class="category-choice">
      <input type="radio" name="newCategoryColor" value="#8e24aa">
      <span class="category-frame" style="border-color: #8e24aa">紫</span>
    </label>
    <label class="category-choice">
      <input type="radio" name="newCategoryColor" value="#fb8c00">
      <span class="category-frame" style="border-color: #fb8c00">橙</span>
    </label>
    <label class="category-choice">
      <input type="radio" name="newCategoryColor" value="#6d4c41">
      <span class="category-frame" style="border-color: #6d4c41">茶</span>
    </label>
    <label class="category-choice">
      <input type="radio" name="newCategoryColor" value="#ec407a">
      <span class="category-frame" style="border-color: #ec407a">桃</span>
    </label>
  </fieldset>
  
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