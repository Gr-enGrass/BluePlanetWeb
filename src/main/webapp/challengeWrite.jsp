<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
String cp = request.getContextPath();											//SavveOcean경로 저장
if (session.getAttribute("memberId") == null) {									//유저 아이디가 없는경우 로그인 페이지로 이동
    response.sendRedirect(cp + "/login.jsp");
    return;
}
String nickname = (String) session.getAttribute("nickname");					//닉네임 받아오기
%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>실천 인증 작성 | BLUE PLANET</title>
<style>
* { box-sizing: border-box; }
body {
    margin: 0;
    background: #020b19;
    color: white;
    font-family: Arial, sans-serif;
}
.write-container {
    max-width: 760px;
    margin: 55px auto;
    padding: 35px;
    background: #0b1b30;
    border: 1px solid #18344e;
    border-radius: 15px;
}
h1 { color: #39c5e8; margin-top: 0; }
.desc { color: #9aafc3; margin-bottom: 30px; }
label { display: block; margin: 20px 0 9px; }
input, textarea {
    width: 100%;
    padding: 13px;
    border: 1px solid #29445e;
    border-radius: 7px;
    background: #071426;
    color: white;
    outline: none;
}
textarea { min-height: 180px; resize: vertical; }
input:focus, textarea:focus { border-color: #39c5e8; }
.author { color: #39c5e8; }
.buttons {
    display: flex;
    justify-content: flex-end;
    gap: 12px;
    margin-top: 25px;
}
button, .cancel {
    padding: 12px 23px;
    border: 0;
    border-radius: 7px;
    cursor: pointer;
    text-decoration: none;
    font-weight: bold;
}
button { background: #39c5e8; color: #02101d; }
.cancel { background: #24384d; color: white; }
</style>
</head>
<body>

<jsp:include page="header.jsp" />

<div class="write-container">
    <h1>실천 인증하기</h1>
    <p class="desc">오늘 실천한 작은 행동을 공유해 주세요.</p>

    <p>작성자: <span class="author"><%= nickname %></span></p>
	
	<%-- challengeWrite로 POST요청 보냄,ChallengeWriteServlet연결(doPost실행) --%>
    <form action="<%= cp %>/challengeWrite"	method="post" enctype="multipart/form-data">	

        <label>제목</label>
        <input type="text" name="title" maxlength="200" placeholder="게시글 제목을 입력하세요" required>

        <label>실천 사진</label>
        <input type="file" name="image" accept="image/jpeg,image/png,image/gif,image/webp" required>		<%-- 보여주는 형식제한 실제X --%>

        <label>실천 내용</label>
        <textarea name="content" placeholder="오늘 어떤 실천을 했는지 작성해 주세요." required></textarea>

        <div class="buttons">
            <a href="<%= cp %>/challenge.jsp" class="cancel">취소</a>
            <button type="submit">게시글 등록</button>									<%-- 폼 전송 --%>
        </div>
    </form>
</div>

</body>
</html>
