<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String cp = request.getContextPath();																	//SaveOcean경로 저장
%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>BLUE PLANET | Solutions for Our Ocean</title>

<script src="https://cdnjs.cloudflare.com/ajax/libs/gsap/3.13.0/gsap.min.js"></script>						<%-- 요소의 위치, 크기, 투명도 등을 애니메이션으로 변경 --%>
<script src="https://cdnjs.cloudflare.com/ajax/libs/gsap/3.13.0/ScrollTrigger.min.js"></script>				<%-- 스크롤 위치에 따라 애니메이션을 실행하거나 제어 --%>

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

/* COMMON */
.eyebrow {
    color: #54d7ff;
    font-size: 12px;
    font-weight: 700;
    letter-spacing: 4px;
    margin-bottom: 20px;
}

.section-title {
    font-size: clamp(38px, 5vw, 68px);
    line-height: 1.22;
    letter-spacing: -2px;
    font-weight: 800;
}

.blue-text {
    color: #48d6ff;
}

/* HERO */
.solution-hero {
    position: relative;
    height: 100vh;
    min-height: 720px;
    overflow: hidden;
    display: flex;
    align-items: center;
    padding: 0 10%;
    background:
        radial-gradient(ellipse at 75% 45%, rgba(0,145,190,.24), transparent 38%),
        linear-gradient(120deg, #020b19 5%, #06213b 55%, #031326 100%);
}

.hero-orb {
    position: absolute;
    width: 620px;
    height: 620px;
    right: 8%;
    top: 50%;
    transform: translateY(-50%);
    border-radius: 50%;
    border: 1px solid rgba(84,215,255,.2);
    box-shadow: 0 0 100px rgba(36,174,220,.12), inset 0 0 100px rgba(36,174,220,.08);
}

.hero-orb::before,
.hero-orb::after {
    content: "";
    position: absolute;
    border-radius: 50%;
    border: 1px solid rgba(84,215,255,.16);
}

.hero-orb::before {
    inset: 45px;
}

.hero-orb::after {
    inset: 100px;
}

.hero-copy {
    position: relative;
    z-index: 2;
    max-width: none;
}

.hero-copy h1 {
    font-size: clamp(48px, 7vw, 100px);
    line-height: 1.08;
    letter-spacing: -4px;
    margin-bottom: 30px;
}

.hero-copy p {
    color: rgba(255,255,255,.75);
    font-size: 18px;
    line-height: 1.9;
}

.hero-scroll {
    position: absolute;
    bottom: 55px;
    left: 10%;
    color: rgba(255,255,255,.65);
    font-size: 10px;
    letter-spacing: 3px;
}

.hero-scroll span {
    display: inline-block;
    margin-left: 12px;
    font-size: 18px;
    animation: arrowMove 1.5s infinite;
}

@keyframes arrowMove {
    0%, 100% { transform: translateY(0); }
    50% { transform: translateY(8px); }
}

/* SCROLL STORY */
.solution-story {
    position: relative;
    height: 360vh;
    background: #020b19;
}

.solution-stage {
    position: sticky;
    top: 0;
    width: 100%;
    height: 100vh;
    overflow: hidden;
    isolation: isolate;
    background: #020b19;
}

.solution-scene {
    position: absolute;
    inset: 0;
    overflow: hidden;
    visibility: hidden;
    opacity: 0;
}

.solution-scene.scene-one {
    z-index: 1;
    visibility: visible;
    opacity: 1;
}

.solution-scene.scene-two { z-index: 2; }
.solution-scene.scene-three { z-index: 3; }

.scene-bg {
    position: absolute;
    inset: -5%;
    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
    transform: scale(1.12);
    will-change: transform;
}

/* 이미지가 아직 없을 때도 화면이 비어 보이지 않도록 배경색을 지정 */
.scene-one .scene-bg {
    background-image:
        linear-gradient(90deg, rgba(2,11,25,.96), rgba(2,11,25,.35)),
        url("<%= cp %>/images/solution_reduce.png");
    background-color: #06304a;
}

.scene-two .scene-bg {
    background-image:
        linear-gradient(90deg, rgba(2,11,25,.96), rgba(2,11,25,.35)),
        url("<%= cp %>/images/solution_recycle.png");
    background-color: #06405a;
}

.scene-three .scene-bg {
    background-image:
        linear-gradient(90deg, rgba(2,11,25,.96), rgba(2,11,25,.35)),
        url("<%= cp %>/images/solution_action.png");
    background-color: #07506a;
}

.scene-shade {
    position: absolute;
    inset: 0;
    background: linear-gradient(90deg, rgba(0,8,22,.35), transparent 75%),
                linear-gradient(0deg, rgba(0,5,20,.55), transparent 55%);
    pointer-events: none;
}

.scene-content {
    position: absolute;
    z-index: 5;
    left: 10%;
    top: 50%;
    transform: translateY(-40%);
    max-width: 760px;
    opacity: 0;
    pointer-events: none;
}

.scene-content h2 {
    font-size: clamp(42px, 5.4vw, 74px);
    line-height: 1.2;
    letter-spacing: -2.5px;
    margin-bottom: 26px;
}

.scene-content p {
    color: rgba(255,255,255,.82);
    font-size: 17px;
    line-height: 1.9;
}

.scene-number {
    display: inline-flex;
    align-items: center;
    gap: 13px;
    color: #54d7ff;
    font-size: 12px;
    font-weight: 700;
    letter-spacing: 3px;
    margin-bottom: 24px;
}

.scene-number::after {
    content: "";
    width: 45px;
    height: 1px;
    background: #54d7ff;
}

.scene-indicator {
    position: absolute;
    z-index: 20;
    right: 7%;
    bottom: 12%;
    display: flex;
    align-items: center;
    gap: 13px;
    font-size: 13px;
    letter-spacing: 2px;
}

.current-scene {
    font-size: 23px;
    font-weight: 800;
    color: #54d7ff;
}

.indicator-line {
    width: 45px;
    height: 1px;
    background: rgba(255,255,255,.6);
}

.story-guide {
    position: absolute;
    z-index: 20;
    bottom: 5%;
    left: 10%;
    color: rgba(255,255,255,.6);
    font-size: 10px;
    letter-spacing: 3px;
}

/* DETAIL SECTION */
.action-section {
    position: relative;
    padding: 150px 10% 170px;
    background: linear-gradient(180deg, #020b19 0%, #04172a 100%);
}

.action-heading {
    width: 800px;
    height: 244px;
    margin-bottom: 75px;
}

.action-heading .eyebrow {
    height: 34px;
    margin-bottom: 20px;
}

.action-heading h2 {
    height: 130px;
    font-size: 52px;
    line-height: 1.25;
    letter-spacing: -2px;
    margin-bottom: 22px;
}

.action-heading p {
    width: 760px;
    height: 58px;
    overflow: hidden;
    color: rgba(255,255,255,.65);
    font-size: 16px;
    line-height: 1.8;
}

.action-grid {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    grid-template-rows: minmax(310px, 310px);
    grid-auto-rows: 310px;
    align-items: stretch;
    gap: 24px;
}

.action-card {
    position: relative;
    display: flex;
    flex-direction: column;
    align-self: stretch;
    width: 100%;
    height: 310px !important;
    min-height: 310px;
    max-height: 310px;
    min-width: 0;
    padding: 38px 32px;
    box-sizing: border-box;
    overflow: hidden;
    border: 1px solid rgba(84,215,255,.18);
    background: linear-gradient(145deg, rgba(13,54,79,.72), rgba(4,19,36,.9));
    transform: none;
    transition: border-color .35s, background .35s;
}

.action-card:hover {
    transform: none;
    border-color: rgba(84,215,255,.7);
    background: linear-gradient(145deg, rgba(14,75,105,.8), rgba(4,19,36,.95));
}

.card-index {
    color: #54d7ff;
    font-size: 13px;
    letter-spacing: 3px;
    margin-bottom: 38px;
}

.action-card h3 {
    font-size: 25px;
    margin-bottom: 17px;
}

.action-card p {
    color: rgba(255,255,255,.65);
    font-size: 14px;
    line-height: 1.9;
}

/* FINAL CTA */
.solution-cta {
    position: relative;
    padding: 130px 10%;
    text-align: center;
    overflow: hidden;
    background:
        radial-gradient(ellipse at center, rgba(0,145,190,.2), transparent 55%),
        #020b19;
}

.solution-cta h2 {
    font-size: 54px;
    line-height: 1.3;
    letter-spacing: -2px;
    margin-bottom: 25px;
}

.solution-cta p {
    color: rgba(255,255,255,.7);
    font-size: 16px;
    line-height: 1.8;
    margin-bottom: 38px;
}

.cta-button {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    min-width: 190px;
    padding: 17px 30px;
    border: 1px solid #48d6ff;
    color: #48d6ff;
    font-size: 13px;
    letter-spacing: 2px;
    transition: .3s;
}

.cta-button:hover {
    color: #020b19;
    background: #48d6ff;
}

footer {
    padding: 28px 7%;
    border-top: 1px solid rgba(255,255,255,.1);
    color: rgba(255,255,255,.4);
    font-size: 11px;
    letter-spacing: 1px;
    text-align: center;
}
</style>
</head>

<body>

<jsp:include page="/header.jsp" />															<%-- 헤더 불러오기 --%>

<main>
    <!-- INTRO -->
    <section class="solution-hero">
        <div class="hero-orb"></div>

        <div class="hero-copy">
            <p class="eyebrow">THE WAY TO SAVE OUR OCEAN</p>
            <h1>
                바다를 위한<br>
                <span class="blue-text">작은 변화</span>가<br>
                큰 파도를 만듭니다.
            </h1>
            <p>
                바다를 지키는 일은 거창한 행동에서 시작되지 않습니다.<br>
                우리의 일상 속 작은 선택이 바다의 미래를 바꿀 수 있습니다.
            </p>
        </div>

        <div class="hero-scroll">SCROLL TO FIND THE SOLUTION <span>↓</span></div>
    </section>

    <section class="solution-story" id="solutionStory">
        <div class="solution-stage" id="solutionStage">

            <!-- SOLUTION 01 -->
            <section class="solution-scene scene-one" id="solutionOne">
                <div class="scene-bg"></div>
                <div class="scene-shade"></div>

                <div class="scene-content">
                    <div class="scene-number">SOLUTION 01</div>
                    <h2>
                        일회용품 대신<br>
                        <span class="blue-text">다회용품</span>을 사용하세요.
                    </h2>
                    <p>
                        무심코 사용하는 일회용 플라스틱은 바다로 흘러가<br>
                        오랜 시간 분해되지 않고 해양 생태계를 위협합니다.<br>
                        텀블러와 장바구니처럼 반복해서 사용할 수 있는 물건을 선택해 보세요.
                    </p>
                </div>
            </section>

            <!-- SOLUTION 02 -->
            <section class="solution-scene scene-two" id="solutionTwo">
                <div class="scene-bg"></div>
                <div class="scene-shade"></div>

                <div class="scene-content">
                    <div class="scene-number">SOLUTION 02</div>
                    <h2>
                        올바른 분리배출로<br>
                        <span class="blue-text">자원의 순환</span>을 만드세요.
                    </h2>
                    <p>
                        재활용품은 내용물을 비우고 깨끗하게 분리하는 것이 중요합니다.<br>
                        재질에 따라 정확하게 분리배출하면 불필요한 폐기물을 줄이고<br>
                        새로운 자원으로 다시 사용할 수 있습니다.
                    </p>
                </div>
            </section>

            <!-- SOLUTION 03 -->
            <section class="solution-scene scene-three" id="solutionThree">
                <div class="scene-bg"></div>
                <div class="scene-shade"></div>

                <div class="scene-content">
                    <div class="scene-number">SOLUTION 03</div>
                    <h2>
                        관심을 행동으로,<br>
                        <span class="blue-text">함께 바다를 지켜요.</span>
                    </h2>
                    <p>
                        해변 정화 활동에 참여하고 환경 보호 캠페인을 주변에 알려보세요.<br>
                        혼자서는 작아 보이는 행동도 함께하면 큰 변화를 만들 수 있습니다.<br>
                        바다를 위한 실천에 지금 동참해 주세요.
                    </p>
                </div>
            </section>

            <div class="scene-indicator">
                <span class="current-scene" id="currentScene">01</span>
                <span class="indicator-line"></span>
                <span>03</span>
            </div>

            <div class="story-guide">KEEP SCROLLING TO MAKE A CHANGE</div>
        </div>
    </section>

    <section class="action-section">
        <div class="action-heading">
            <p class="eyebrow">START FROM YOUR DAILY LIFE</p>
            <h2>오늘부터 실천할 수 있는<br><span class="blue-text">세 가지 약속</span></h2>
            <p>
                완벽하지 않아도 괜찮습니다. 할 수 있는 것부터 하나씩 시작해 보세요.
                <br>지속적인 실천이 깨끗한 바다를 만드는 가장 확실한 방법입니다.
            </p>
        </div>

        <div class="action-grid">
            <article class="action-card">
                <div class="card-index">01 / REDUCE</div>
                <h3>플라스틱 줄이기</h3>
                <p>
                    개인 컵과 장바구니를 사용하고 불필요한 포장과 <br>일회용품 사용을 줄여보세요.
                </p>
            </article>

            <article class="action-card">
                <div class="card-index">02 / RECYCLE</div>
                <h3>제대로 분리배출하기</h3>
                <p>
                    재활용품의 내용물을 비우고 세척한 뒤 재질과 종류에 맞게 <br>분리배출하세요.
                </p>
            </article>

            <article class="action-card">
                <div class="card-index">03 / PARTICIPATE</div>
                <h3>환경 보호에 참여하기</h3>
                <p>
                    해변 정화 활동과 환경 캠페인에 참여하고 바다 <br>보호의 중요성을 알려주세요.
                </p>
            </article>
        </div>
    </section>

    <section class="solution-cta">
        <p class="eyebrow">OUR OCEAN, OUR RESPONSIBILITY</p>
        <h2>바다의 미래는<br><span class="blue-text">우리의 선택</span>에 달려 있습니다.</h2>
        <p>
            지금의 작은 실천이 다음 세대에게 깨끗한 바다를 남깁니다.<br>
            이제 직접 행동으로 옮겨보세요.
        </p>
        <a href="<%= cp %>/challenge.jsp" class="cta-button">실천하러 가기 ↗</a>
    </section>
</main>

<footer>
    BLUE PLANET · SAVE OUR OCEAN
</footer>

<script>
gsap.registerPlugin(ScrollTrigger);										//GSAP에 ScrollTrigger 플러그인을 등록

const header = document.querySelector("#mainHeader");					//ID가 mainHeader인 요소
const story = document.querySelector("#solutionStory");					//ID가 solutionStory인 요소

const scene1 = document.querySelector("#solutionOne");					//ID가 solutionOne인 요소
const scene2 = document.querySelector("#solutionTwo");					//ID가 solutionTwo인 요소
const scene3 = document.querySelector("#solutionThree");				//ID가 solutionThree인 요소

const bg1 = scene1.querySelector(".scene-bg");							//클래스가 scene-bg인 요소
const bg2 = scene2.querySelector(".scene-bg");							//클래스가 scene-bg인 요소
const bg3 = scene3.querySelector(".scene-bg");							//클래스가 scene-bg인 요소

const content1 = scene1.querySelector(".scene-content");				//클래스가 scene-content인 요소
const content2 = scene2.querySelector(".scene-content");				//클래스가 scene-content인 요소	
const content3 = scene3.querySelector(".scene-content");				//클래스가 scene-content인 요소
		
const currentScene = document.querySelector("#currentScene");			//클래스가 current-scene인 요소

//초기화
gsap.set(scene1, { autoAlpha: 1 });
gsap.set([scene2, scene3], { autoAlpha: 0 });

gsap.set([bg1, bg2, bg3], {
    scale: 1.12
});

gsap.set(content1, {
    opacity: 1,
    y: 0
});

gsap.set([content2, content3], {
    opacity: 0,
    y: 50
});

//스크롤 타임라인
const solutionTimeline = gsap.timeline({								//GSAP 타임라인 객체를 solutionTimeline에 저장
    scrollTrigger: {													//생성한 타임라인을 스크롤과 연결
        trigger: story,	
        start: "top top",												//요소의 위쪽이 브라우저 화면의 위쪽에 도달하면 시작
        end: "bottom bottom",											//요소의 아래쪽이 브라우저 화면의 아래쪽에 도달하면 종료
        scrub: 1,														//스크롤 진행에 애니메이션을 연결
        invalidateOnRefresh: true										//새로고침이나 화면 크기 변경 등에 따른 재계산
    }
});

/* 첫 번째 장면 */
solutionTimeline.to(bg1, {
    scale: 1,
    duration: 1,
    ease: "none"
}, 0);

solutionTimeline.to(content1, {
    opacity: 0,
    y: -45,
    duration: 0.35
}, 0.75);

/* 두 번째 장면 */
solutionTimeline.to(scene2, {
    autoAlpha: 1,
    duration: 0.35
}, 1);

solutionTimeline.to(bg2, {
    scale: 1,
    duration: 1,
    ease: "none"
}, 1);

solutionTimeline.to(content2, {
    opacity: 1,
    y: 0,
    duration: 0.4
}, 1.2);

solutionTimeline.to(content2, {
    opacity: 0,
    y: -45,
    duration: 0.35
}, 1.8);

/* 세 번째 장면 */
solutionTimeline.to(scene3, {
    autoAlpha: 1,
    duration: 0.35
}, 2);

solutionTimeline.to(bg3, {
    scale: 1,
    duration: 1,
    ease: "none"
}, 2);

solutionTimeline.to(content3, {
    opacity: 1,
    y: 0,
    duration: 0.4
}, 2.2);


ScrollTrigger.create({													//스크롤 위치를 감지하는 새로운 ScrollTrigger 객체를 만드는 함수
    trigger: story,	
    start: "top top",													//위쪽이 화면 위쪽에 도달할 때 시작
    end: "bottom bottom",												//아래쪽이 화면 아래쪽에 도달할 때 종료
    onUpdate: function(self) {											//스크롤 위치가 변경되어 ScrollTrigger의 진행 상황이 갱신될 때마다 실행되는 콜백 함수
        if (self.progress < 0.34) {										//스크롤 진행률이 34% 미만일떄 01 표시	
            currentScene.textContent = "01";
        } else if (self.progress < 0.67) {								//스크롤 진행률이 67% 미만일떄 02 표시
            currentScene.textContent = "02";
        } else {
            currentScene.textContent = "03";							//스크롤 진행률이 67% 이상일떄 03 표시	
        }
    }
});

function updateHeader() {
    header.classList.toggle("scrolled", window.scrollY > 50);			//세로 스크롤 위치가 50px을 초과하면 scrolled ㅋ클래스 적용
}

window.addEventListener("scroll", updateHeader, { passive: true });		//브라우저에서 스크롤 이벤트가 발생할 때 updateHeader()를 실행
updateHeader();

// 제목 영역도 별도 이동 애니메이션 없이 고정 표시

gsap.set(".action-card", {
    clearProps: "opacity,transform"
});

window.addEventListener("load", function() {							//페이지가 완전히 로딩되면 실행
    if (document.fonts && document.fonts.ready) {						//브라우저가 웹 폰트 로딩 상태를 관리하는 기능을 사용할 수 있는지 확인
        document.fonts.ready.then(function() {
            ScrollTrigger.refresh();									//폰트 로딩까지 완료된 다음 ScrollTrigger의 위치를 다시 계산
        });
    } else {
        ScrollTrigger.refresh();										//폰트 로딩을 기다릴 수 없는 환경에서도 스크롤 위치 계산
    }
});
</script>

</body>
</html>
