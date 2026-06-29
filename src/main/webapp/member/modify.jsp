<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<!-- member/modify.jsp -->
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
	<h1>회원정보 수정 페이지</h1>
	
	<form action="/user/update" method="post">
		id : <input type="text" name="id" value="${ses.id }" readonly="readonly"> <br>
		password : <input type="password" name="pw" placeholder="password..."><br>
		email : <input type="text" name="email" value="${ses.email }"><br>
		phone : <input type="text" name="phone" value="${ses.phone }"><br>
		
		최종로그인 : <span>${ses.lastlogin }</span><br>
		등록일 : <span>${ses.regdate }</span><br>
		
		<button type="submit">회원정보수정</button>
		<button type="reset">취소</button>
		<a href="/user/remove"><button type="button">회원탈퇴</button></a>
	</form>
	
	<a href="/"><button>home</button></a>
	
	
	<script type="text/javascript">
		const update_msg = `<c:out value="${update_msg }"></c:out>`;
		if(update_msg == 'Fail'){
			alert('회원정보 수정이 실패하였습니다. 다시 시도해주세요.');
		}
		
		const delete_msg = `<c:out value="${delete_msg }"></c:out>`;
		if(delete_msg == 'Fail'){
			alert('회원삭제 실패!');
		}
	</script>

</body>
</html>