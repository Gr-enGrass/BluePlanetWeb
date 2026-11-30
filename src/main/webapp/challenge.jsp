<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>

<%!
    // HTML 특수문자 처리(XSS공격 방지)
    public String escapeHtml(Object value) {

        if (value == null) {
            return "";
        }

        String str = String.valueOf(value);										//문자열로 변환

        str = str.replace("&", "&amp;");										//문자 변환
        str = str.replace("<", "&lt;");
        str = str.replace(">", "&gt;");
        str = str.replace("\"", "&quot;");
        str = str.replace("'", "&#39;");

        return str;
    }
%>

<%
    String cp = request.getContextPath();										//SaveOcean경로 저장					

    // 서블릿을 거치지 않고 직접 접근한 경우 목록 조회
    if (request.getAttribute("postList") == null) {								//서블릿을 거치지 않은경우 postList가 없음
        response.sendRedirect(cp + "/challengeList");							//challengeListServlet으로 이동
        return;
    }

    List<Map<String, Object>> postList =										//리스트 맵 생성 및 Servlet에서 전달한 게시글 목록 가져오기
        (List<Map<String, Object>>) request.getAttribute("postList");

    String errorMessage = (String) request.getAttribute("errorMessage");		//Servlet에서 전달한 오류 메시지를 가져옴
%>

<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>BLUE PLANET | 챌린지</title>

<style>
* {
    box-sizing: border-box;
}

body {
    margin: 0;
    background: #020b19;
    color: white;
    font-family: Arial, sans-serif;
}

/* CHALLENGE MAIN */

.challenge-container {
    width: 100%;
    max-width: 760px;
    margin: 0 auto;
    padding: 125px 20px 100px;
}

.challenge-heading {
    margin-bottom: 35px;
}

.challenge-heading h1 {
    font-size: 32px;
    margin-bottom: 12px;
    letter-spacing: 1px;
}

.challenge-heading h1 span {
    color: #39c5e8;
}

.challenge-heading p {
    color: rgba(255,255,255,0.6);
    font-size: 14px;
    line-height: 1.7;
}

/* POST CARD */

.post-card {
    width: 100%;
    margin-bottom: 45px;
    padding-bottom: 30px;
    border-bottom: 1px solid rgba(255,255,255,0.12);
}

/* POST HEADER */

.post-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 16px;
}

.post-user {
    display: flex;
    align-items: center;
    gap: 12px;
}

.profile-circle {
    width: 43px;
    height: 43px;
    border-radius: 50%;
    background: linear-gradient(135deg, #39c5e8, #12638b);
    display: flex;
    align-items: center;
    justify-content: center;
    color: #02111f;
    font-size: 19px;
}

.post-nickname {
    font-size: 14px;
    font-weight: bold;
}

.post-date {
    color: rgba(255,255,255,0.45);
    font-size: 12px;
    margin-top: 5px;
}

/* POST IMAGE */

.post-image {
    width: 100%;
    aspect-ratio: 4 / 4.2;
    background: #0b1c2d;
    border-radius: 13px;
    overflow: hidden;
}

.post-image img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    display: block;
}

/* POST CONTENT */

.post-actions {
    display: flex;
    align-items: center;
    gap: 20px;
    margin: 17px 0;
}

.action-item {
    display: flex;
    align-items: center;
    gap: 7px;
    color: rgba(255,255,255,0.8);
    font-size: 14px;
}

.action-item span {
    font-size: 21px;
}

.post-title {
    font-size: 18px;
    font-weight: bold;
    margin-bottom: 10px;
}

.post-content {
    color: rgba(255,255,255,0.7);
    font-size: 14px;
    line-height: 1.8;
    white-space: pre-wrap;
    word-break: break-word;
}

/* EMPTY */

.empty-post {
    text-align: center;
    padding: 90px 20px;
    border: 1px dashed rgba(57,197,232,0.3);
    border-radius: 15px;
}

.empty-post .empty-icon {
    font-size: 45px;
    margin-bottom: 20px;
}

.empty-post h2 {
    font-size: 20px;
    margin-bottom: 12px;
}

.empty-post p {
    color: rgba(255,255,255,0.55);
    font-size: 14px;
    line-height: 1.7;
}

/* ERROR */

.error-message {
    padding: 15px;
    margin-bottom: 25px;
    background: rgba(255,80,80,0.1);
    border: 1px solid rgba(255,80,80,0.3);
    color: #ff9999;
    border-radius: 8px;
    font-size: 14px;
}

/* WRITE BUTTON */

.write-btn {
    position: fixed;
    right: 40px;
    bottom: 35px;
    width: 62px;
    height: 62px;
    border-radius: 50%;

    display: flex;
    align-items: center;
    justify-content: center;

    background: #39c5e8;
    color: #020b19;
    font-size: 38px;
    font-weight: 300;
    text-decoration: none;

    box-shadow: 0 5px 25px rgba(57,197,232,0.3);
    transition: 0.3s;
    z-index: 999;
}

.write-btn:hover {
    transform: scale(1.1);
    background: #48d6ff;
}

@media (max-width: 600px) {

    .challenge-container {
        padding: 110px 15px 90px;
    }

    .challenge-heading h1 {
        font-size: 26px;
    }

    .write-btn {
        right: 20px;
        bottom: 20px;
        width: 55px;
        height: 55px;
    }
}
</style>
</head>

<body>

<jsp:include page="/header.jsp" />												<%-- 헤더 불러오기 --%>

<main class="challenge-container">

    <div class="challenge-heading">
        <h1>OUR <span>CHALLENGE</span></h1>

        <p>
            작은 실천이 모여 푸른 지구를 만듭니다.<br>
            다른 사람들의 환경보호 실천을 확인하고 함께 참여해 보세요.
        </p>
    </div>

    <% if (errorMessage != null) { %>											<%-- 에러메세지가 있으면 변환(XSS공격방지)해서 출력 --%>

        <div class="error-message">
            <%= escapeHtml(errorMessage) %>
        </div>

    <% } %>

    <% if (postList != null && !postList.isEmpty()) { %>						<%-- postList가 정상적으로 들어온 경우 --%>

        <% for (Map<String, Object> post : postList) { %>						<%-- 모든요소 순회 --%>	

            <article class="post-card">

                <div class="post-header">

                    <div class="post-user">

                        <div class="profile-circle">♻</div>

                        <div>

                            <div class="post-nickname">
                                <%= escapeHtml(post.get("nickname")) %>			<%-- 닉네임 출력 --%>	
                            </div>

                            <div class="post-date">
                                <%= escapeHtml(post.get("createdAt")) %>		<%-- 게시일 출력 --%>
                            </div>

                        </div>

                    </div>

                </div>

                <div class="post-image">

                    <img
                    	<%-- 문자열이 /로 시작하는지 확인후 없으면 붙혀서 처리 --%>
                        src="<%= cp %><%= escapeHtml(post.get("imagePath")).startsWith("/") ? escapeHtml(post.get("imagePath")) : "/" + escapeHtml(post.get("imagePath")) %>"
                        alt="환경보호 실천 인증 사진">

                </div>

                <div class="post-actions">
                </div>

                <div class="post-title">
                    <%= escapeHtml(post.get("title")) %>									<%-- 제목 출력 --%>
                </div>

                <div class="post-content"><%= escapeHtml(post.get("content")) %></div>		<%-- 내용 출력 --%>

            </article>

        <% } %>

    <% } else { %>

        <div class="empty-post">

            <div class="empty-icon">🌊</div>

            <h2>아직 등록된 챌린지가 없습니다.</h2>

            <p>
                첫 번째 환경보호 실천을 공유해 보세요.<br>
                여러분의 작은 행동이 지구를 바꿉니다.
            </p>

        </div>

    <% } %>

</main>

<a href="<%= cp %>/challengeWrite.jsp" class="write-btn" title="챌린지 글쓰기">+</a>

</body>
</html>
