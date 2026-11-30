<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String cp = request.getContextPath();											//SaveOcean경로 저장

    if (session.getAttribute("memberId") != null) {									//이미 로그인 한 사용자라면 로그인 페이지 접근 불가
        response.sendRedirect(cp + "/index.jsp");
        return;
    }

    String error = (String) request.getAttribute("error");							//오류 메세지 가져오기(Object->String 형변환)	
%>

<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>로그인 | BLUE PLANET</title>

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

/* 로그인 영역 */

.login-section {
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 120px 20px 60px;
}

.login-container {
    width: 100%;
    max-width: 440px;
    padding: 45px 40px;
    background: rgba(10, 27, 47, 0.95);
    border: 1px solid rgba(57, 197, 232, 0.2);
    border-radius: 16px;
    box-shadow: 0 15px 50px rgba(0, 0, 0, 0.3);
}

.login-title {
    text-align: center;
}

.login-title h1 {
    font-size: 30px;
    font-weight: 800;
    letter-spacing: 3px;
}

.login-title span {
    color: #39c5e8;
}

.login-title p {
    margin-top: 14px;
    color: #9aafc3;
    font-size: 14px;
}

.title-line {
    width: 45px;
    height: 3px;
    background: #39c5e8;
    margin: 25px auto 35px;
    border-radius: 10px;
}

/* 입력 폼 */

.form-group {
    margin-bottom: 22px;
}

.form-group label {
    display: block;
    margin-bottom: 10px;
    color: #dceaf5;
    font-size: 14px;
    font-weight: 600;
}

.form-group input {
    width: 100%;
    height: 50px;
    padding: 0 15px;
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
    margin-bottom: 20px;
    background: rgba(255, 80, 80, 0.1);
    border: 1px solid rgba(255, 80, 80, 0.3);
    border-radius: 7px;
    color: #ff8585;
    font-size: 13px;
    text-align: center;
}

/* 로그인 버튼 */

.login-button {
    width: 100%;
    height: 51px;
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

.login-button:hover {
    background: #65d9f5;
    transform: translateY(-2px);
}

/* 하단 링크 */

.bottom-text {
    margin-top: 27px;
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
    .login-container {
        padding: 38px 25px;
    }
}
</style>
</head>

<body>

<jsp:include page="header.jsp" />												<%-- 헤더 불러오기 --%>

<section class="login-section">

    <div class="login-container">

        <div class="login-title">
            <h1>WELCOME <span>BACK</span></h1>
            <p>다시 돌아오신 것을 환영합니다.</p>
        </div>

        <div class="title-line"></div>

        <% if (error != null) { %>												<%-- 에러메세지가 있다면 출력 --%>
            <div class="error-message">
                <%= error %>
            </div>
        <% } %>

        <form action="<%= cp %>/login" method="post">							<%-- login.jsp로 POST요청 보냄,LoginServlet연결(doPost실행) --%>

            <div class="form-group">
                <label for="userId">아이디</label>
                <input
                    type="text"
                    id="userId"
                    name="userId"
                    placeholder="아이디를 입력하세요"
                    autocomplete="username"
                    required>
            </div>

            <div class="form-group">
                <label for="password">비밀번호</label>
                <input
                    type="password"
                    id="password"
                    name="password"
                    placeholder="비밀번호를 입력하세요"
                    autocomplete="current-password"
                    required>
            </div>

            <button type="submit" class="login-button">							<%-- 폼 제출 --%>
                로그인
            </button>

        </form>

        <div class="bottom-text">
            아직 회원이 아니신가요?
            <a href="<%= cp %>/join.jsp">회원가입</a>
        </div>

    </div>

</section>

</body>
</html>
