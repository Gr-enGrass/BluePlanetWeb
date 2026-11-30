<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String cp = request.getContextPath();													//SaveOcean경로 저장

    if (session.getAttribute("memberId") != null) {											//이미 로그인 한 사용자라면 회원가입 페이지 접근 불가
        response.sendRedirect(cp + "/index.jsp");
        return;
    }

    String error = (String) request.getAttribute("error");									//오류 메세지 가져오기(Object->String 형변환)	
%>

<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>회원가입 | BLUE PLANET</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    background: #020b19;
    color: white;
    font-family: 'Noto Sans KR', Arial, sans-serif;
    min-height: 100vh;
}

/* 회원가입 영역 */

.join-section {
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 120px 20px 60px;
}

.join-container {
    width: 100%;
    max-width: 460px;
    padding: 42px 40px;
    background: rgba(10, 27, 47, 0.95);
    border: 1px solid rgba(57, 197, 232, 0.2);
    border-radius: 16px;
    box-shadow: 0 15px 50px rgba(0, 0, 0, 0.3);
}

.join-title {
    text-align: center;
    margin-bottom: 10px;
}

.join-title h1 {
    font-size: 28px;
    font-weight: 800;
    letter-spacing: 2px;
}

.join-title span {
    color: #39c5e8;
}

.join-title p {
    margin-top: 13px;
    color: #9aafc3;
    font-size: 14px;
}

.title-line {
    width: 45px;
    height: 3px;
    background: #39c5e8;
    margin: 22px auto 28px;
    border-radius: 10px;
}

/* 입력 폼 */

.form-group {
    margin-bottom: 18px;
}

.form-group label {
    display: block;
    margin-bottom: 9px;
    font-size: 14px;
    font-weight: 600;
    color: #dceaf5;
}

.form-group input {
    width: 100%;
    height: 47px;
    padding: 0 14px;
    background: #071426;
    border: 1px solid #29445e;
    border-radius: 7px;
    color: white;
    font-size: 14px;
    outline: none;
    transition: 0.3s;
}

.form-group input:focus {
    border-color: #39c5e8;
    box-shadow: 0 0 0 2px rgba(57, 197, 232, 0.1);
}

.form-group input::placeholder {
    color: #647b91;
}

/* 오류 메시지 */

.error-message {
    padding: 12px;
    margin-bottom: 18px;
    background: rgba(255, 80, 80, 0.1);
    border: 1px solid rgba(255, 80, 80, 0.3);
    border-radius: 7px;
    color: #ff8585;
    font-size: 13px;
    text-align: center;
}

/* 버튼 */

.join-button {
    width: 100%;
    height: 50px;
    margin-top: 8px;
    background: #39c5e8;
    border: none;
    border-radius: 7px;
    color: #020b19;
    font-size: 15px;
    font-weight: 700;
    cursor: pointer;
    transition: 0.3s;
}

.join-button:hover {
    background: #65d9f5;
    transform: translateY(-2px);
}

/* 하단 링크 */

.bottom-text {
    margin-top: 25px;
    text-align: center;
    color: #9aafc3;
    font-size: 13px;
}

.bottom-text a {
    color: #39c5e8;
    text-decoration: none;
    font-weight: 600;
    margin-left: 5px;
}

.bottom-text a:hover {
    color: white;
}

@media (max-width: 480px) {
    .join-container {
        padding: 35px 25px;
    }
}
</style>
</head>

<body>

<jsp:include page="header.jsp" />															<%-- 헤더 불러오기 --%>

<section class="join-section">

    <div class="join-container">

        <div class="join-title">
            <h1>JOIN <span>US</span></h1>
            <p>BLUE PLANET과 함께 지구를 지켜주세요.</p>
        </div>

        <div class="title-line"></div>

        <% if (error != null) { %>															<%-- 에러메세지가 있다면 출력 --%>	
            <div class="error-message">
                <%= error %>
            </div>
        <% } %>

        <form action="<%= cp %>/join" method="post">										<%-- join.jsp로 POST요청 보냄, JoinServlet연결(doPost실행) --%>

            <div class="form-group">
                <label for="userId">아이디</label>
                <input
                    type="text"
                    id="userId"
                    name="userId"
                    maxlength="30"
                    placeholder="사용할 아이디를 입력하세요"
                    autocomplete="username"
                    required>
            </div>

            <div class="form-group">
                <label for="password">비밀번호</label>
                <input
                    type="password"
                    id="password"
                    name="password"
                    placeholder="비밀번호 8자 이상"
                    autocomplete="new-password"
                    required>
            </div>

            <div class="form-group">
                <label for="passwordConfirm">비밀번호 확인</label>
                <input
                    type="password"
                    id="passwordConfirm"
                    name="passwordConfirm"
                    placeholder="비밀번호를 다시 입력하세요"
                    autocomplete="new-password"
                    required>
            </div>

            <div class="form-group">
                <label for="nickname">닉네임</label>
                <input
                    type="text"
                    id="nickname"
                    name="nickname"
                    maxlength="30"
                    placeholder="사용할 닉네임을 입력하세요"
                    required>
            </div>

            <div class="form-group">
                <label for="phone">전화번호</label>
                <input
                    type="tel"
                    id="phone"
                    name="phone"
                    maxlength="20"
                    placeholder="010-0000-0000"
                    autocomplete="tel"
                    required>
            </div>

            <button type="submit" class="join-button">										<%-- 폼 제출 --%>
                회원가입
            </button>

        </form>

        <div class="bottom-text">
            이미 계정이 있으신가요?
            <a href="<%= cp %>/login.jsp">로그인</a>											
        </div>

    </div>

</section>

</body>
</html>
