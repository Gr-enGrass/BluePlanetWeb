	<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
	<%
	    String cp = request.getContextPath();																//Ocean경로 저장
	%>
	<!DOCTYPE html>
	<html lang="ko">
	<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>BLUE PLANET | Save Our Ocean</title>
	
	<script src="https://cdnjs.cloudflare.com/ajax/libs/gsap/3.13.0/gsap.min.js"></script>					<%-- 요소의 위치, 크기, 투명도 등을 애니메이션으로 변경 --%>
	<script src="https://cdnjs.cloudflare.com/ajax/libs/gsap/3.13.0/ScrollTrigger.min.js"></script>			<%-- 스크롤 위치에 따라 애니메이션을 실행하거나 제어 --%>
	
	<style>
	* {
	    margin: 0;
	    padding: 0;
	    box-sizing: border-box;
	}
	
	body {
	    background: #020b19;
	    color: white;
	    font-family: Arial, "Noto Sans KR", sans-serif;
	    overflow-x: hidden;
	}
	
	a {
	    color: inherit;
	    text-decoration: none;
	}
	
	/* STORY */
	
	.ocean-story {
	    position: relative;
	    height: 400vh;
	    background: #020b19;
	}
	
	.ocean-stage {
	    position: sticky;
	    top: 0;
	    width: 100%;
	    height: 100vh;
	    height: 100svh;
	    overflow: hidden;
	    isolation: isolate;
	    background: #020b19;
	}
	
	/* SCENES */
	
	.ocean-scene {
	    position: absolute;
	    inset: 0;
	    width: 100%;
	    height: 100%;
	    overflow: hidden;
	    visibility: hidden;
	    opacity: 0;
	}
	
	.scene-one {
	    z-index: 1;
	    visibility: visible;
	    opacity: 1;
	}
	
	.scene-two {
	    z-index: 2;
	}
	
	.scene-three {
	    z-index: 3;
	}
	
	/* BACKGROUND */
	
	.scene-bg {
	    position: absolute;
	    inset: -5%;
	    background-size: cover;
	    background-position: center;
	    background-repeat: no-repeat;
	    will-change: transform;
	}
	
	.scene-overlay {
	    position: absolute;
	    inset: 0;
	    z-index: 2;
	    pointer-events: none;
	}
	
	.overlay-one {
	    background: linear-gradient(
	        to bottom,
	        rgba(0,12,30,0.02),
	        rgba(0,10,28,0.05) 45%,
	        rgba(0,5,20,0.25)
	    );
	}
	
	.overlay-two {
	    background: linear-gradient(
	        to bottom,
	        rgba(0,8,25,0.15),
	        rgba(0,8,25,0.3) 50%,
	        rgba(0,5,20,0.65)
	    );
	}
	
	.overlay-three {
	    background: linear-gradient(
	        to bottom,
	        rgba(0,0,0,0.1),
	        rgba(0,0,0,0.6)
	    );
	}
	
	/* TEXT */
	
	.scene-content {
	    position: absolute;
	    z-index: 5;
	    left: 10%;
	    right: 10%; 
	    bottom: 20%;
	    max-width: none;
	
	    opacity: 0;
	    transform: translateY(50px);
	    pointer-events: none;
	}
	
	.scene-label {
	    font-size: 12px;
	    font-weight: 700;
	    letter-spacing: 4px;
	    color: #54d7ff;
	    margin-bottom: 20px;
	}
	
	.scene-content h1 {
	    font-size: clamp(34px, 5vw, 68px);
	    line-height: 1.25;
	    font-weight: 800;
	    letter-spacing: -2px;
	    margin-bottom: 22px;
	}
	
	.scene-content p {
	    font-size: 17px;
	    line-height: 1.8;
	    color: rgba(255,255,255,0.82);
	}
	
	/* GLITCH */
	
	.glitch-layer {
	    position: absolute;
	    inset: -3%;
	    z-index: 4;
	    background-size: cover;
	    background-position: center;
	    background-repeat: no-repeat;
	    opacity: 0;
	    pointer-events: none;
	    will-change: transform, opacity, clip-path;
	}
	
	.glitch-a {
	    filter: saturate(2) contrast(1.6) hue-rotate(-25deg);
	    mix-blend-mode: screen;
	}
	
	.glitch-b {
	    filter: saturate(2) contrast(1.7) hue-rotate(90deg);
	    mix-blend-mode: screen;
	}
	
	.glitch-noise {
	    position: absolute;
	    inset: 0;
	    z-index: 6;
	    opacity: 0;
	    pointer-events: none;
	
	    background-image: repeating-linear-gradient(
	        0deg,
	        transparent 0px,
	        transparent 3px,
	        rgba(255,255,255,0.12) 4px,
	        transparent 5px
	    );
	
	    mix-blend-mode: screen;
	}
	
	.glitch-flash {
	    position: absolute;
	    inset: 0;
	    z-index: 7;
	    background: white;
	    opacity: 0;
	    pointer-events: none;
	}
	
	/* INDICATOR */
	
	.scene-indicator {
	    position: absolute;
	    z-index: 20;
	    right: 6%;
	    bottom: 12%;
	
	    display: flex;
	    align-items: center;
	    gap: 12px;
	
	    font-size: 13px;
	    letter-spacing: 2px;
	}
	
	.current-scene {
	    font-size: 22px;
	    font-weight: bold;
	}
	
	.indicator-line {
	    width: 45px;
	    height: 1px;
	    background: rgba(255,255,255,0.6);
	}
	
	.scroll-guide {
	    position: absolute;
	    z-index: 20;
	    bottom: 5%;
	    left: 50%;
	    transform: translateX(-50%);
	    color: rgba(255,255,255,0.7);
	    font-size: 10px;
	    letter-spacing: 3px;
	    text-align: center;
	}
	
	.scroll-guide span {
	    display: block;
	    margin-top: 8px;
	    font-size: 20px;
	    animation: arrowMove 1.5s infinite;
	}
	
	@keyframes arrowMove {
	    0%, 100% { transform: translateY(0); }
	    50% { transform: translateY(8px); }
	}
	
	.glitch-trigger {
	    position: absolute;
	    top: 300vh;
	    left: 0;
	    width: 1px;
	    height: 1px;
	    pointer-events: none;
	}
	
	
	</style>
	</head>
	
	<body>
	
	<jsp:include page="/header.jsp" />																<%-- 헤더 불러오기 --%>
	
	<div class="ocean-story" id="oceanStory">
	
	    <div class="ocean-stage" id="oceanStage">
	
	        <!-- SCENE 1 : 깨끗한 바다 -->
	
	        <section class="ocean-scene scene-one" id="sceneOne">
	
	            <div class="scene-bg"
	                 style="background-image:url('<%= cp %>/images/ocean_clean.png')">
	            </div>
	
	            <div class="scene-overlay overlay-one"></div>
	
	            <div class="scene-content">
	                <p class="scene-label">BLUE PLANET</p>
	
	                <h1>
	                    바다는 <br>
	                    얼마나 <br>
	                    깨끗할까요?
	                </h1>
	
	                <p>아름답고 평화로운 바다.</p>
	            </div>
	
	        </section>
	
	        <!-- SCENE 2 : 플라스틱 오염 -->
	
	        <section class="ocean-scene scene-two" id="sceneTwo">
	
	            <div class="scene-bg"
	                 style="background-image:url('<%= cp %>/images/plastic_pollution.png')">
	            </div>
	
	            <div class="scene-overlay overlay-two"></div>
	
	            <div class="scene-content">
	                <p class="scene-label">THE HIDDEN DANGER</p>
	
	                <h1>
	                    아름다운 바다 아래<br>
	                    무슨 일이 일어나고 있을까요?
	                </h1>
	
	                <p>
	                    우리가 버린 플라스틱은 바다 생물에게 위협이 됩니다.
	                </p>
	            </div>
	
	        </section>
	
	        <!-- SCENE 3 : 쓰레기섬 -->
	
	        <section class="ocean-scene scene-three" id="sceneThree">
	
	            <div class="scene-bg"
	                 style="background-image:url('<%= cp %>/images/garbage_patch.png')">
	            </div>
	
	            <div class="glitch-layer glitch-a"
	                 style="background-image:url('<%= cp %>/images/garbage_patch.png')">
	            </div>
	
	            <div class="glitch-layer glitch-b"
	                 style="background-image:url('<%= cp %>/images/garbage_patch.png')">
	            </div>
	
	            <div class="glitch-noise"></div>									
	            <div class="glitch-flash"></div>
	
	            <div class="scene-overlay overlay-three"></div>
	
	            <div class="scene-content">
	                <p class="scene-label">
	                    THE GREAT PACIFIC GARBAGE PATCH
	                </p>
	
	                <h1>
	                    이것이 우리가 만든<br>
	                    바다의 현실입니다.
	                </h1>
	
	                <p>
	                    눈에 보이지 않던 오염은 결국 거대한 문제가 되었습니다.
	                </p>
	            </div>
	
	        </section>
	
	        <div class="scene-indicator">
	            <span class="current-scene">01</span>
	            <span class="indicator-line"></span>
	            <span>03</span>
	        </div>
	
	        <div class="scroll-guide">
	            SCROLL TO DESCEND
	            <span>↓</span>
	        </div>
	
	    </div>
	
	    <div class="glitch-trigger" id="glitchTrigger"></div>
	
	</div>
	
	<script>
	gsap.registerPlugin(ScrollTrigger);										//GSAP에 ScrollTrigger 플러그인을 등록
	
	const stage = document.querySelector("#oceanStage");					//ID가 oceanStage인 요소
	
	const scene1 = document.querySelector("#sceneOne");						//ID가 sceneOne인 요소	
	const scene2 = document.querySelector("#sceneTwo");						//ID가 sceneTwo인 요소
	const scene3 = document.querySelector("#sceneThree");					//ID가 sceneThree인 요소	
	
	const bg1 = scene1.querySelector(".scene-bg");							//클래스가 scene-bg인 요소
	const bg2 = scene2.querySelector(".scene-bg");							//클래스가 scene-bg인 요소
	const bg3 = scene3.querySelector(".scene-bg");							//클래스가 scene-bg인 요소
	
	const content1 = scene1.querySelector(".scene-content");				//클래스가 scene-content인 요소			
	const content2 = scene2.querySelector(".scene-content");				//클래스가 scene-content인 요소	
	const content3 = scene3.querySelector(".scene-content");				//클래스가 scene-content인 요소	
	
	const glitchA = scene3.querySelector(".glitch-a");						//글리치 관련 변수 저장	
	const glitchB = scene3.querySelector(".glitch-b");
	const noise = scene3.querySelector(".glitch-noise");
	const flash = scene3.querySelector(".glitch-flash");
	
	const currentScene = document.querySelector(".current-scene");			//클래스가 current-scene인 요소
	
	let glitchTimeline = null;												//GSAP 타임라인 객체를 저장할 변수	
	let glitchPlaying = false;												//글리치 애니메이션이 실행 중인지 확인하기 위한 상태 변수
	
	
	//초기 상태 설정
	gsap.set(scene1, { autoAlpha: 1 });
	gsap.set(scene2, { autoAlpha: 0 });
	gsap.set(scene3, { autoAlpha: 0 });
	
	gsap.set(bg1, {
	    scale: 1.1,															//1.1배 확대
	    yPercent: 0															//아래 쪽으로 0% 이동
	});
	
	gsap.set(bg2, {
	    scale: 1.2,
	    yPercent: 8
	});
	
	gsap.set(bg3, {
	    scale: 1.1
	});
	
	gsap.set(content1, {
	    opacity: 1,															//불투명하게
	    y: 0
	});
	
	gsap.set([content2, content3], {
	    opacity: 0,															//투명하게	
	    y: 50
	});
	
	
	//1번 배경에서 2번 배경으로 전환
	const mainTimeline = gsap.timeline({
	    scrollTrigger: {
	        trigger: ".ocean-story",										//스크롤 감지 기준 요소
	        start: "top top",												//애니메이션 시작 위치
	        end: "bottom bottom",											//애니메이션 종료 위치
	        scrub: 1,														//스크롤 진행에 애니메이션을 연결
	        invalidateOnRefresh: true										//새로고침이나 화면 크기 변경 등에 따른 재계산
	    }
	});
	
	// 1번 배경 움직임
	mainTimeline.to(bg1, {
	    scale: 1.2,
	    yPercent: -5,
	    duration: 2,
	    ease: "none"
	}, 0);
	
	// 1번 텍스트 사라짐
	mainTimeline.to(content1, {
	    opacity: 0,
	    y: -40,
	    duration: 0.5
	}, 1);
	
	// 2번 장면 등장
	mainTimeline.to(scene2, {
	    autoAlpha: 1,
	    duration: 0.5
	}, 1.5);
	
	// 2번 배경 이동
	mainTimeline.to(bg2, {
	    scale: 1.04,
	    yPercent: 0,
	    duration: 2,
	    ease: "none"
	}, 1.5);
	
	// 2번 텍스트 등장
	mainTimeline.to(content2, {
	    opacity: 1,
	    y: 0,
	    duration: 0.6
	}, 2);
	

	
	//3번 배경에서 위로 올라갈때 초기화
	function resetGlitch() {
		
	    if (glitchTimeline) {												//타임라인이 존재하면
	        glitchTimeline.kill();											//애니메이션을 중단하고 제거
	        glitchTimeline = null;											//초기화
	    }
	
	    glitchPlaying = false;												//글리치가 재생 중이라는 상태 해제
	
	    gsap.killTweensOf(stage);											//지정한 요소에 실행 중인 GSAP 애니메이션을 중단
	
	    //초기화
	    gsap.set(stage, {
	        x: 0,
	        y: 0
	    });
	
	    gsap.set(scene3, {
	        autoAlpha: 0
	    });
	
	    gsap.set(scene2, {
	        autoAlpha: 1
	    });
	
	    gsap.set(content3, {
	        opacity: 0,
	        y: 50
	    });
	
	    gsap.set([glitchA, glitchB, noise, flash], {
	        opacity: 0,
	        x: 0,
	        y: 0,
	        skewX: 0,
	        clearProps: "clipPath"
	    });
	
	    gsap.set(bg3, {
	        scale: 1.1,
	        clearProps: "filter"
	    });
	}
	
	
	//한번 트리거로 재생
	function playGlitch() {
	
	    if (glitchPlaying) return;											//이미 실행중이라면 종료(중복 방지)
	
	    glitchPlaying = true;												//글리치가 재생 중이라는 상태 표시
	
	    // 글리치 시작 시 3번 장면 활성화
	    gsap.set(scene3, {
	        autoAlpha: 1
	    });
	
	    gsap.set(content3, {
	        opacity: 0,
	        y: 50
	    });
	
	    gsap.to(content2, {
	        opacity: 0,
	        y: -30,
	        duration: 0.25
	    });
	
	    glitchTimeline = gsap.timeline({
	        onComplete: function() {
	
	            gsap.set(scene2, {
	                autoAlpha: 0
	            });
	
	            gsap.set(scene3, {
	                autoAlpha: 1
	            });
	
	            gsap.set(stage, {
	                x: 0,
	                y: 0
	            });
	
	            gsap.set([glitchA, glitchB, noise, flash], {
	                opacity: 0,
	                x: 0,
	                y: 0,
	                skewX: 0
	            });
	
	            gsap.to(content3, {
	                opacity: 1,
	                y: 0,
	                duration: 0.7,
	                ease: "power2.out"
	            });
	        }
	    });
	    
	    glitchTimeline.timeScale(4);
	
	    // 화면 흔들림
	    glitchTimeline.to(stage, {
	        x: -12,
	        duration: 0.06
	    });
	
	    glitchTimeline.to(stage, {
	        x: 14,
	        duration: 0.06
	    });
	
	    glitchTimeline.to(stage, {
	        x: -8,
	        duration: 0.06
	    });
	
	    glitchTimeline.to(stage, {
	        x: 8,
	        duration: 0.06
	    });
	
	    glitchTimeline.to(stage, {
	        x: 0,
	        duration: 0.06
	    });
	
	    // RGB 분리
	    glitchTimeline.to(glitchA, {
	        opacity: 0.95,
	        x: -30,
	        y: 6,
	        skewX: 10,
	        clipPath: "inset(5% 0 65% 0)",
	        duration: 0.12
	    });
	
	    glitchTimeline.to(glitchB, {
	        opacity: 0.9,
	        x: 30,
	        y: -6,
	        skewX: -10,
	        clipPath: "inset(55% 0 15% 0)",
	        duration: 0.12
	    }, "<");
	
	    // 노이즈
	    glitchTimeline.to(noise, {
	        opacity: 0.85,
	        duration: 0.12
	    }, "<");
	
	    // 배경 왜곡
	    glitchTimeline.to(bg3, {
	        scale: 1.18,
	        filter: "contrast(2) saturate(2)",
	        duration: 0.25
	    }, "<");
	
	    // 강한 흔들림
	    glitchTimeline.to(stage, {
	        x: 18,
	        y: -5,
	        duration: 0.05
	    });
	
	    glitchTimeline.to(stage, {
	        x: -18,
	        y: 5,
	        duration: 0.05
	    });
	
	    glitchTimeline.to(stage, {
	        x: 12,
	        y: -3,
	        duration: 0.05
	    });
	
	    glitchTimeline.to(stage, {
	        x: -8,
	        y: 2,
	        duration: 0.05
	    });
	
	    glitchTimeline.to(stage, {
	        x: 0,
	        y: 0,
	        duration: 0.08
	    });
	
	    // 화면 플래시
	    glitchTimeline.to(flash, {
	        opacity: 0.8,
	        duration: 0.05
	    });
	
	    glitchTimeline.to(flash, {
	        opacity: 0,
	        duration: 0.15
	    });
	
	    // RGB 레이어 제거
	    glitchTimeline.to([glitchA, glitchB], {
	        opacity: 0,
	        x: 0,
	        y: 0,
	        skewX: 0,
	        duration: 0.2
	    });
	
	    // 노이즈 제거
	    glitchTimeline.to(noise, {
	        opacity: 0,
	        duration: 0.2
	    }, "<");
	
	    // 배경 정상화
	    glitchTimeline.to(bg3, {
	        scale: 1,
	        filter: "none",
	        duration: 0.4
	    }, "<");
	
	    // 이전 장면 제거
	    glitchTimeline.to(scene2, {
	        autoAlpha: 0,
	        duration: 0.2
	    }, "<");
	}
	
	
	ScrollTrigger.create({													//스크롤 위치를 감지하는 새로운 ScrollTrigger 객체를 만드는 함수
	    trigger: "#glitchTrigger",											//ID가 glitchTrigger인 요소	
	    start: "top 70%",													//감시 대상 요소의 위쪽에서 70%		
	
	    onEnter: function() {												//시작지점에 아래로 진입시 실행	
	        playGlitch();													//글리치
	    },
	
	    onLeaveBack: function() {											//위쪽으로 스크롤해 시작지점위로 올라가면 실행			
	        resetGlitch();													//글리치 리셋	
	    }
	});
	
	
	ScrollTrigger.create({													//스크롤 위치를 감지하는 새로운 ScrollTrigger 객체를 만드는 함수
	    trigger: ".ocean-story",											//클래스가 ocean-story인 요소
	    start: "top top",													//.ocean-story의 위쪽이 화면 위쪽에 도달할 때 시작					
	    end: "bottom bottom",												//.ocean-story의 아래쪽이 화면 아래쪽에 도달할 때 종료		
	
	    onUpdate: function(self) {											//스크롤 위치가 변경되어 ScrollTrigger의 진행 상황이 갱신될 때마다 실행되는 콜백 함수		
	
	        if (glitchPlaying) {											
	            currentScene.textContent = "03";							//글리치효과가 실행된 이후 상태일때는 03 표시
	        }
	        else if (self.progress < 0.45) {
	            currentScene.textContent = "01";							//스크롤 진행률이 45% 미만일떄 01 표시
	        }
	        else {
	            currentScene.textContent = "02";							//스크롤 진행률이 45% 이상일때 02 표시
	        }
	    }
	});
	
	
	window.addEventListener("scroll", function() {							//사용자가 페이지를 스크롤할 때마다 내부 코드가 실행
	
	    document.querySelector("#mainHeader").classList.toggle(				//id가 mainHeader인 요소를 찾아옴
	        "scrolled",
	        window.scrollY > 50												//스크롤이 50px을 초과하면 헤더 높이가 줄어들고 배경이 반투명해짐
	    );
	
	});
	
	
	window.addEventListener("load", function() {							//페이지가 완전히 로딩되면 실행
	    ScrollTrigger.refresh();											//ScrollTrigger가 페이지의 레이아웃과 스크롤 위치를 계산함
	});
	</script>
	
	</body>
	</html>
