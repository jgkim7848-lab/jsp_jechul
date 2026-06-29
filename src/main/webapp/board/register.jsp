<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style type="text/css">
/* 전체 레이아웃 */
body {
  font-family: 'Segoe UI', Arial, sans-serif;
  margin: 20px;
  background-color: #f9f9f9;
  color: #333;
}

/* 제목 */
h1, h3 {
  color: #2c3e50;
  margin-bottom: 10px;
}

/* 테이블 공통 스타일 */
table {
  border-collapse: collapse;
  width: 100%;
  margin-bottom: 20px;
  background-color: #fff;
}

table th, table td {
  border: 1px solid #ddd;
  padding: 8px 12px;
  text-align: left;
}

table th {
  background-color: #f0f0f0;
  font-weight: bold;
}

/* 버튼 공통 스타일 */
button {
  background-color: #3498db;
  color: white;
  border: none;
  padding: 6px 12px;
  margin: 4px;
  border-radius: 4px;
  cursor: pointer;
  transition: background-color .2s;
}

button:hover {
  background-color: #2980b9;
}

/* 입력창 */
input[type="text"], input[type="file"], textarea, select {
  padding: 6px;
  margin: 4px 0;
  border: 1px solid #ccc;
  border-radius: 4px;
  width: auto;
}

/* 댓글 영역 */
#commentLine {
  background-color: #fff;
  border: 1px solid #ddd;
  padding: 10px;
  margin-top: 10px;
}

#commentLine div {
  margin-bottom: 8px;
}

/* 이미지 */
img {
  border: 1px solid #ccc;
  border-radius: 4px;
  margin: 8px 0;
}

</style>
</head>
<body>
	<h1>글쓰기 페이지</h1>
	
	<form action="/brd/insert" method="post" enctype="multipart/form-data">
		제목: <input type="text" name="title" placeholder="제목을 입력하세요."><br>
		작성자 : <input type="text" name="writer" value="${ses.id }" readonly="readonly"><br>
		내용:
		<textarea rows="10" cols="30" name="contents" placeholder="내용을 입력하세요."></textarea><br>
		file: <input type="file" name="imagefile">
		
		<button type="submit">등록</button>
		<button type="reset">취소</button>
	</form>
	
	

	
	
</body>
</html>