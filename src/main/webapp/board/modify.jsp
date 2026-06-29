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

<h1>수정 페이지</h1>

	<img alt="" src="/_fileUpload/${board.imagefile }" width="500px">
	
	<form action="/brd/update" method="post" enctype="multipart/form-data">
		<input type="hidden" name="imagefile" value="${board.imagefile }">
		번호: <input type="text" name="bno" value="${board.bno }" readonly="readonly"><br>
		제목: <input type="text" name="title" value="${board.title }"><br>
		작성자 : <input type="text" name="writer" value="${board.writer }" readonly="readonly"><br>
		작성일 : <span>${board.regdate }</span><br>
		수정일 : <span>${board.moddate }</span><br>
		내용:
		<textarea rows="10" cols="30" name="contents" >${board.contents }</textarea><br>
		file: <input type="file" name="newfile">
		
		<button type="submit">수정</button>
		<a href="/brd/detail?bno=${board.bno }"><button type="button">취소</button></a>
	</form>

</body>
</html>