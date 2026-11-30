<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String cp = request.getContextPath();																		//SaveOcean경로 저장
%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>BLUE PLANET | 해양오염의 문제점</title>

<script src="https://cdnjs.cloudflare.com/ajax/libs/gsap/3.13.0/gsap.min.js"></script>							<%-- 요소의 위치, 크기, 투명도 등을 애니메이션으로 변경 --%>
<script src="https://cdnjs.cloudflare.com/ajax/libs/gsap/3.13.0/ScrollTrigger.min.js"></script>					<%-- 스크롤 위치에 따라 애니메이션을 실행하거나 제어 --%>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

html {
    scroll-behavior: smooth;
}

body {
    background: #020b19;
    color: #fff;
    font-family: Arial, "Noto Sans KR", sans-serif;
    overflow-x: hidden;
}

a {
    color: inherit;
    text-decoration: none;
}

/* 메인 화면 */
.problem-hero {
    position: relative;
    min-height: 100vh;
    display: flex;
    align-items: center;
    padding: 140px 10% 100px;
    overflow: hidden;
    background:
        linear-gradient(90deg, rgba(1,10,25,0.88), rgba(1,10,25,0.35)),
        url("<%= cp %>/images/plastic_pollution.png") center/cover no-repeat;
}

.problem-hero::after {
    content: "";
    position: absolute;
    inset: 0;
    background: linear-gradient(to bottom, transparent 55%, #020b19 100%);
    pointer-events: none;
}

.hero-content {
    position: relative;
    z-index: 1;
    max-width: 850px;
}

.eyebrow {
    color: #54d7ff;
    font-size: 12px;
    font-weight: 700;
    letter-spacing: 4px;
    margin-bottom: 24px;
}

.hero-content h1 {
    font-size: clamp(42px, 6vw, 78px);
    line-height: 1.2;
    letter-spacing: -3px;
    margin-bottom: 28px;
}

.hero-content h1 span {
    color: #55d9f5;
}

.hero-content p {
    max-width: 620px;
    color: rgba(255,255,255,0.8);
    font-size: 17px;
    line-height: 1.9;
}

.hero-scroll {
    position: absolute;
    z-index: 2;
    left: 50%;
    bottom: 35px;
    transform: translateX(-50%);
    color: rgba(255,255,255,0.65);
    font-size: 10px;
    letter-spacing: 3px;
    text-align: center;
}

.hero-scroll span {
    display: block;
    margin-top: 10px;
    font-size: 22px;
    animation: arrowMove 1.5s infinite;
}

@keyframes arrowMove {
    0%, 100% { transform: translateY(0); }
    50% { transform: translateY(8px); }
}

/* 공통 섹션 */
.section {
    padding: 120px 10%;
}

.section-heading {
    max-width: 760px;
    margin-bottom: 55px;
}

.section-label {
    color: #54d7ff;
    font-size: 12px;
    font-weight: 700;
    letter-spacing: 4px;
    margin-bottom: 18px;
}

.section-heading h2 {
    font-size: clamp(30px, 4vw, 52px);
    line-height: 1.3;
    letter-spacing: -1.5px;
    margin-bottom: 20px;
}

.section-heading p {
    color: rgba(255,255,255,0.65);
    font-size: 16px;
    line-height: 1.9;
}

/* 문제 카드 */
.problem-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 22px;
}

.problem-card {
    min-height: 330px;
    padding: 34px 30px;
    border: 1px solid rgba(111,205,235,0.16);
    background: linear-gradient(145deg, rgba(13,54,79,0.55), rgba(3,18,37,0.72));
    transition: transform 0.35s, border-color 0.35s, background 0.35s;
}

.problem-card:hover {
    transform: translateY(-8px);
    border-color: rgba(72,214,255,0.6);
    background: linear-gradient(145deg, rgba(16,75,103,0.65), rgba(3,18,37,0.82));
}

.card-number {
    color: #54d7ff;
    font-size: 13px;
    letter-spacing: 2px;
    margin-bottom: 48px;
}

.problem-card h3 {
    font-size: 23px;
    margin-bottom: 18px;
}

.problem-card p {
    color: rgba(255,255,255,0.65);
    font-size: 14px;
    line-height: 1.9;
}

/* 쓰레기섬 설명 */
.garbage-section {
    display: grid;
    grid-template-columns: 1fr 1fr;
    align-items: center;
    gap: 70px;
    background: #041326;
}

.garbage-image {
    min-height: 440px;
    background:
        linear-gradient(to top, rgba(2,11,25,0.25), transparent),
        url("<%= cp %>/images/garbage_patch.png") center/cover no-repeat;
    border: 1px solid rgba(111,205,235,0.18);
}

.garbage-copy h2 {
    font-size: clamp(30px, 4vw, 48px);
    line-height: 1.3;
    margin-bottom: 25px;
}

.garbage-copy p {
    color: rgba(255,255,255,0.68);
    font-size: 15px;
    line-height: 2;
    margin-bottom: 18px;
}

/* 오염이 이어지는 과정 */
.process-section {
    text-align: center;
}

.process-section .section-heading {
    margin-left: auto;
    margin-right: auto;
}

.process-list {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 14px;
    text-align: left;
}

.process-item {
    padding: 28px 22px;
    border-top: 2px solid #36bddd;
    background: rgba(13,54,79,0.32);
}

.process-item span {
    display: block;
    color: #54d7ff;
    font-size: 12px;
    letter-spacing: 2px;
    margin-bottom: 22px;
}

.process-item h3 {
    font-size: 18px;
    margin-bottom: 12px;
}

.process-item p {
    color: rgba(255,255,255,0.62);
    font-size: 13px;
    line-height: 1.8;
}

/* 마무리 */
.problem-ending {
    padding: 110px 10%;
    text-align: center;
    background: linear-gradient(180deg, #020b19, #07304a);
}

.problem-ending p {
    color: #54d7ff;
    font-size: 12px;
    letter-spacing: 4px;
    margin-bottom: 20px;
}

.problem-ending h2 {
    font-size: clamp(30px, 4vw, 52px);
    line-height: 1.4;
    margin-bottom: 32px;
}

.action-link {
    display: inline-block;
    padding: 14px 28px;
    border: 1px solid rgba(84,215,255,0.7);
    border-radius: 30px;
    color: #8ce7ff;
    font-size: 14px;
    transition: 0.3s;
}

.action-link:hover {
    color: #020b19;
    background: #54d7ff;
}

/* 푸터 */
footer {
    padding: 30px 7%;
    background: #010711;
    color: rgba(255,255,255,0.4);
    font-size: 12px;
    text-align: center;
}

/* 등장 애니메이션 */
.reveal {
    opacity: 0;
    transform: translateY(35px);
}

</style>
</head>

<body>

<jsp:include page="/header.jsp" />																	<%-- 헤더 불러오기 --%>

<main>
    <section class="problem-hero">
        <div class="hero-content">
            <p class="eyebrow">THE PROBLEM OF OCEAN POLLUTION</p>
            <h1>
                바다를 위협하는<br>
                보이지 않는 <span>오염</span>
            </h1>
            <p>
                바다에 버려진 플라스틱은 쉽게 사라지지 않습니다.
                해양 생물과 바다 생태계에 <br>남긴 흔적은
                우리가 생각하는 것보다 오래 이어집니다.
            </p>
        </div>

        <div class="hero-scroll">
            SCROLL TO EXPLORE
            <span>↓</span>
        </div>
    </section>

    <section class="section">
        <div class="section-heading reveal">
            <p class="section-label">WHY IT MATTERS</p>
            <h2>해양 플라스틱 오염,<br>무엇이 문제일까요?</h2>
            <p>
                플라스틱 쓰레기는 바다에 떠다니거나 해저에 쌓이고,
                시간이 지나면서 작은 조각으로 부서지기도 합니다.
                <br>이 과정에서 다양한 해양 생물이 영향을 받습니다.
            </p>
        </div>

        <div class="problem-grid">
            <article class="problem-card reveal">
                <p class="card-number">01 / MARINE LIFE</p>
                <h3>해양 생물의 피해</h3>
                <p>
                    바다거북, 바닷새, 물고기 등은 플라스틱을 먹이로 착각해<br>
                    삼키거나 버려진 그물과 끈에 몸이 걸릴 수 있습니다.
                </p>
            </article>

            <article class="problem-card reveal">
                <p class="card-number">02 / MICROPLASTICS</p>
                <h3>미세플라스틱</h3>
                <p>
                    큰 플라스틱은 햇빛과 파도 등의 영향을 받아 작은 조각으로
                    부서집니다. <br>이렇게 만들어진 미세플라스틱은 물과 퇴적물,
                    생물의 <br>몸속에서도 발견됩니다.
                </p>
            </article>

            <article class="problem-card reveal">
                <p class="card-number">03 / ECOSYSTEM</p>
                <h3>생태계의 균형</h3>
                <p>
                    쓰레기는 서식지를 훼손하고 생물의 먹이 활동과 이동을
                    <br>방해할 수 있습니다. 이러한 영향은 먹이 관계를 통해
                    <br>생태계 전반으로 이어질 수 있습니다.
                </p>
            </article>
        </div>
    </section>

    <section class="section garbage-section">
        <div class="garbage-image reveal" role="img" aria-label="태평양 쓰레기 지대 이미지"></div>

        <div class="garbage-copy reveal">
            <p class="section-label">GREAT PACIFIC GARBAGE PATCH</p>
            <h2>바다 한가운데 모이는<br>플라스틱 쓰레기</h2>
            <p>
                해류와 바람의 영향으로 플라스틱과 여러 해양 쓰레기가
                특정 해역에 모이기도 합니다. <br>태평양의 거대한 쓰레기 지대가
                대표적인 사례입니다.
            </p>
            <p>
                쓰레기 지대는 단단한 땅처럼 형성된 섬이 아닙니다.
                바다 표면과 물속에 다양한 크기의 플라스틱 조각과
                버려진 <br>어구 등이 넓게 분포하는 해역입니다.
            </p>
        </div>
    </section>

    <section class="section process-section">
        <div class="section-heading reveal">
            <p class="section-label">FROM LAND TO OCEAN</p>
            <h2>육지에서 시작된 오염은<br>어떻게 바다로 이어질까요?</h2>
            <p>
                일상에서 버려진 쓰레기는 배수로와 하천을 거쳐
                바다로 흘러갈 수 있습니다. 바다에 도착한 쓰레기는
                해류를 따라 이동하며 넓은 해역으로 퍼집니다.
            </p>
        </div>

        <div class="process-list">
            <article class="process-item reveal">
                <span>STEP 01</span>
                <h3>무분별한 폐기</h3>
                <p>일회용품과 플라스틱 제품이 제대로 수거되지 않고 <br>버려집니다.</p>
            </article>

            <article class="process-item reveal">
                <span>STEP 02</span>
                <h3>하천과 바다 유입</h3>
                <p>빗물과 하천, 바람 등을 통해 쓰레기가 바다로 이동합니다.</p>
            </article>

            <article class="process-item reveal">
                <span>STEP 03</span>
                <h3>해양 확산과 축적</h3>
                <p>해류를 따라 이동하거나 특정 해역에 모여 축적됩니다.</p>
            </article>

            <article class="process-item reveal">
                <span>STEP 04</span>
                <h3>생태계에 미치는 영향</h3>
                <p>해양 생물과 서식지가 오염으로 인해 지속적인 <br>위협을 받습니다.</p>
            </article>
        </div>
    </section>

    <section class="problem-ending">
        <p>CHANGE STARTS WITH US</p>
        <h2>문제를 아는 것에서<br>변화는 시작됩니다.</h2>
        <a href="<%= cp %>/solution.jsp" class="action-link">해결방안 알아보기 →</a>
    </section>
</main>

<footer>
    BLUE PLANET | Save Our Ocean
</footer>

<script>
gsap.registerPlugin(ScrollTrigger);											//ScrollTrigger 플러그인을 사용할 수 있도록 등록

// 헤더 효과
window.addEventListener("scroll", function() {								//사용자가 페이지를 스크롤할 때마다 내부 코드 실행
    document.querySelector("#mainHeader").classList.toggle(					//id가 mainHeader인 요소를 찾아옴
        "scrolled",
        window.scrollY > 50													////스크롤이 50px을 초과하면 헤더 높이가 줄어들고 배경이 반투명해짐	
    );
});

// 스크롤 등장 효과
gsap.utils.toArray(".reveal").forEach(function(item) {						//.reveal이라는 클래스를 가진 모든 요소를 배열 형태로 가져와 반복함
    gsap.to(item, {															//item이라는 요소를 대상으로 애니메이션을 적용	
        opacity: 1,															//불투명	
        y: 0,																//세로위치 변경
        duration: 0.8,														//0.8초동안
        ease: "power2.out",													//처음에는 상대적으로 빠르게 움직이고 끝으로 갈수록 천천히 움직이는 방식
        scrollTrigger: {													//애니메이션을 언제 실행할지 결정
            trigger: item,													//각 요소가 자기 자신의 위치를 기준으로 애니메이션을 실행
            start: "top 85%",												//대상 요소의 위쪽이 화면 아래쪽에서 85% 위치에 도달하면 애니메이션 실행
            toggleActions: "play none none none"							//1	아래로 스크롤해서 진입		play
            																//2	아래로 스크롤해서 영역 이탈	none
																            //3	위로 스크롤해서 다시 진입		none
																            //4	위로 스크롤해서 영역 이탈		none	
        }
    });
});

// 화면 갱신
window.addEventListener("load", function() {								//페이지가 완전히 로딩되면 실행
    ScrollTrigger.refresh();												//ScrollTrigger가 페이지의 레이아웃과 스크롤 위치를 계산함
});
</script>

</body>
</html>
