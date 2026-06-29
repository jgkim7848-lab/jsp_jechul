<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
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
	<h1>게시글 리스트 보기</h1>
	
	<!-- search line -->
	<div>
		<form action="/brd/list" method="get">
			<select name="type">
				<option >Choose...</option>
				<option value="t"> title </option>
				<option value="w"> writer </option>
				<option value="c"> contents </option>
				<option value="twc"> all </option>
			</select>	
			
			<input type="text" name="keyword" placeholder="keyword...">	
			
			<!-- /brd/list => parameter (pageNo, qty) -->
			<input type="hidden" name="pageNo" value="1">
			<input type="hidden" name="qty" value="10">
			<button type="submit">검색</button> 
			<span>검색결과 : ${ph.totalCount }개</span>
		</form>
	</div>

	
	<table border="1">
		<thead>
			<tr>
				<th>no.</th>
				<th>title</th>
				<th>writer</th>
				<th>regdate</th>
			</tr>
		</thead>
		<tbody>
			<c:forEach items="${list }" var="board">
				<tr>
					<td>${board.bno }</td>
					<td>
					 	<a href="/brd/detail?bno=${board.bno }">
					 		<!-- 썸네일 이미지 표시 -->
					 		<img alt="" src="/_fileUpload/th_${board.imagefile }">
					 		${board.title }
					 	</a> 
					</td>
					<td>${board.writer }</td>
					<td>${board.regdate }</td>
				</tr>
			</c:forEach>
		</tbody>
	</table>
	<!-- paging line -->
	<div>
		<!-- 이전  11 ~ 20-->
		<c:if test="${ph.prev }">
			<a href="/brd/list?pageNo=${ph.startPage-1 }&qty=${10 }&type=${ph.pagingVO.type}&keyword=${ph.pagingVO.keyword}"> < </a>
		</c:if>
		
		<!-- 1~10 -->
		<c:forEach begin="${ph.startPage }" end="${ph.endPage }" var="i">
			<a href="/brd/list?pageNo=${i }&qty=${10}&type=${ph.pagingVO.type}&keyword=${ph.pagingVO.keyword}">${i } </a>
		</c:forEach>
		
		<!-- 다음 -->
		<c:if test="${ph.next }">
			<a href="/brd/list?pageNo=${ph.endPage+1 }&qty=${10 }&type=${ph.pagingVO.type}&keyword=${ph.pagingVO.keyword}"> > </a>
		</c:if>
	
	</div>
	
	
	
	
	
	
	
	
	
	
	
	
	
</body>
</html>