<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String cp = request.getContextPath();																	//SaveOcean경로 저장

    String nickname = (String) session.getAttribute("nickname");											//세션으로 닉네임 받아오기		
%>

<style>
/* HEADER */

header {
    position: fixed;																						
    top: 0;
    left: 0;
    width: 100%;
    height: 85px;
    z-index: 1000;

    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 0 7%;

    transition: 0.4s;
}

header.scrolled {
    height: 70px;
    background: rgba(2, 12, 28, 0.9);
    backdrop-filter: blur(12px);
}

.logo {
    font-size: 25px;
    font-weight: 800;
    letter-spacing: 2px;
    color: white;
    text-decoration: none;
}

.logo span {
    color: #39c5e8;
}

.nav-menu {
    display: flex;
    align-items: center;
    gap: 30px;
    list-style: none;
}

.nav-menu a {
    font-size: 14px;
    color: rgba(255,255,255,0.85);
    text-decoration: none;
}

.nav-menu a:hover,
.nav-menu a.active {
    color: #48d6ff;
}

/* MEMBER LOGIN AREA */

.member-area {
    display: flex;
    align-items: center;
    gap: 10px;
    white-space: nowrap;
}

.member-nickname {
    color: rgba(255,255,255,0.9);
    font-size: 13px;
    font-weight: 600;
}

.member-link {
    color: rgba(255,255,255,0.85);
    font-size: 13px;
    text-decoration: none;
    transition: 0.3s;
}

.member-link:hover {
    color: #39c5e8;
}
</style>

<header id="mainHeader">

    <a href="<%= cp %>/index.jsp" class="logo">																<%-- 로고 --%>
        BLUE <span>PLANET</span>
    </a>

    <nav>
        <ul class="nav-menu">																				<%-- 메뉴영역 --%>

            <li>
                <a href="<%= cp %>/problem.jsp"
                   class="<%= request.getRequestURI().endsWith("/problem.jsp") ? "active" : "" %>">			<%-- 사용자가 요청한 URL을 가져와 확인후 css적용 --%>
                    문제점
                </a>
            </li>

            <li>
                <a href="<%= cp %>/solution.jsp"
                   class="<%= request.getRequestURI().endsWith("/solution.jsp") ? "active" : "" %>">		<%-- 사용자가 요청한 URL을 가져와 확인후 css적용 --%>	
                    해결방안
                </a>
            </li>

            <li>
                <a href="<%= cp %>/challenge.jsp"
                   class="<%= request.getRequestURI().endsWith("/challenge.jsp") ? "active" : "" %>">		<%-- 사용자가 요청한 URL을 가져와 확인후 css적용 --%>
                    실천하기
                </a>
            </li>

        </ul>
    </nav>

    <div class="member-area">

        <% if (nickname != null) { %>																		<%-- 세션에서 받아온 닉네임이 있다면(로그인상태) --%>																

            <span class="member-nickname">
                <%= nickname %>님
            </span>

            <a href="<%= cp %>/logout" class="member-link">
                로그아웃
            </a>

        <% } else { %>																						<%-- 세션에서 받아온 닉네임이 없다면(로그아웃상태) --%>

            <a href="<%= cp %>/login.jsp" class="member-link">
                로그인
            </a>

            <a href="<%= cp %>/join.jsp" class="member-link">
                회원가입
            </a>

        <% } %>

    </div>

</header>

<script>
window.addEventListener("scroll", function() {																//스크롤 이벤트가 발생 할 떄 마다 실행

    const header = document.querySelector("#mainHeader");													//HTML에서 id="mainHeader"인 요소를 찾아서 변수에 저장

    if (header) {																							//정상적으로 요소를 찾았다면
        header.classList.toggle("scrolled",window.scrollY > 50);											//50px 초과 시 scrolled 클래스 적용	
    }

});
</script>
