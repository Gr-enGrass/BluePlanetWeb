# 🌊 BLUE PLANET

**해양 환경 보호를 위한 웹 기반 참여형 프로젝트**

BLUE PLANET은 해양 오염의 심각성을 알리고, 환경 보호를 위한 실천을 장려하기 위해 제작한 웹 프로젝트입니다.

해양 쓰레기 문제와 해결 방안을 소개하고, 사용자가 직접 환경 보호 활동을 기록하고 공유할 수 있는 서비스를 제공합니다.

---

## 📌 프로젝트 소개

- **프로젝트명:** BLUE PLANET
- **Repository:** [BluePlanetWeb](https://github.com/Gr-enGrass/BluePlanetWeb)
- **프로젝트 유형:** 웹 애플리케이션

## 🛠️ 기술 스택

| 구분 | 기술 |
|---|---|
| Frontend | HTML, CSS, JavaScript, JSP |
| Backend | Java, Servlet |
| Database | Oracle Database |
| Server | Apache Tomcat 9 |
| IDE | Eclipse |
| Animation | GSAP, ScrollTrigger |
| Authentication | BCrypt |

## ✨ 주요 기능

### 1. 메인 페이지
- BLUE PLANET 프로젝트 소개
- 스크롤 기반 애니메이션 효과
- GSAP 및 ScrollTrigger를 활용한 시각적 연출

### 2. 해양 오염 문제 소개
- 해양 쓰레기 및 플라스틱 오염 문제 소개
- 이미지와 콘텐츠를 활용한 환경 문제 전달

### 3. 해결 방안 소개
- 해양 환경 보호를 위한 실천 방안 안내
- 스크롤 기반 콘텐츠 구성

### 4. 회원 관리
- 회원가입 및 로그인
- BCrypt를 이용한 비밀번호 해시 처리
- Session을 활용한 로그인 상태 관리
- 로그아웃 기능

### 5. 실천하기 (게시판)
- 로그인한 회원의 환경 보호 활동 게시글 작성
- 이미지 업로드 및 서버 저장
- Oracle DB를 이용한 게시글 관리
- 작성자 닉네임 및 게시글 목록 조회

## 🗂️ 프로젝트 구조

```text
BluePlanetWeb/
├── src/
│   └── main/
│       ├── java/
│       │   ├── dao/
│       │   │   ├── DBConnection.java
│       │   │   ├── MemberDAO.java
│       │   │   └── ChallengeDAO.java
│       │   ├── dto/
│       │   │   └── MemberDTO.java
│       │   ├── servlet/
│       │   │   ├── JoinServlet.java
│       │   │   ├── LoginServlet.java
│       │   │   ├── LogoutServlet.java
│       │   │   ├── ChallengeListServlet.java
│       │   │   └── ChallengeWriteServlet.java
│       │   └── db.properties.example
│       │
│       └── webapp/
│           ├── images/
│           ├── WEB-INF/
│           ├── index.jsp
│           ├── problem.jsp
│           ├── solution.jsp
│           ├── challenge.jsp
│           ├── challengeWrite.jsp
│           ├── join.jsp
│           ├── login.jsp
│           └── header.jsp
│
├── sql/
│   └── 해양쓰레기.sql
├── .gitignore
├── README.md
└── LICENSE
```

## 🗄️ 데이터베이스 설계

Oracle Database를 사용하며, 주요 테이블은 다음과 같습니다.

### MEMBER
회원 정보를 저장하는 테이블입니다.

| 컬럼 | 설명 |
|---|---|
| MEMBER_ID | 회원 고유 번호 (PK) |
| USER_ID | 로그인 아이디 |
| PASSWORD_HASH | BCrypt 해시 비밀번호 |
| NICKNAME | 회원 닉네임 |
| PHONE | 전화번호 |
| CREATED_AT | 가입 일자 |

### CHALLENGE_POST
환경 보호 실천 게시글을 저장하는 테이블입니다.

| 컬럼 | 설명 |
|---|---|
| POST_ID | 게시글 고유 번호 (PK) |
| MEMBER_ID | 작성자 회원 번호 (FK) |
| TITLE | 게시글 제목 |
| CONTENT | 게시글 내용 |
| IMAGE_PATH | 업로드 이미지 경로 |
| CREATED_AT | 작성 일자 |

## ⚙️ 실행 환경

- Java JDK 17
- Apache Tomcat 9
- Oracle Database
- Eclipse IDE (Dynamic Web Project)

## 🚀 실행 방법

### 1. 프로젝트 다운로드

```bash
git clone https://github.com/Gr-enGrass/BluePlanetWeb.git
```

### 2. Eclipse에서 프로젝트 가져오기

1. Eclipse 실행
2. File → Import 선택
3. Existing Projects into Workspace 선택
4. 다운로드한 프로젝트 폴더 선택

### 3. 데이터베이스 설정

프로젝트에 포함된 SQL 파일을 Oracle Database에서 실행하여 테이블을 생성합니다.

`src/main/java/db.properties.example` 파일을 참고하여 동일한 위치에 `db.properties` 파일을 생성합니다.

```properties
db.url=jdbc:oracle:thin:@localhost:1521:xe
db.username=본인의_Oracle_계정
db.password=본인의_Oracle_비밀번호
```

※ 실제 DB 접속 정보가 포함된 `db.properties`는 GitHub에 업로드하지 않습니다.

### 4. 서버 실행

1. Eclipse에서 Apache Tomcat 9 서버 설정
2. 프로젝트를 Tomcat 서버에 추가
3. 서버 실행
4. 웹 브라우저에서 접속

```text
http://localhost:8080/SaveOcean/
```

## 📚 주요 구현 내용

- JSP와 Servlet을 활용한 웹 애플리케이션 구현
- DAO와 DTO를 활용한 데이터 처리 구조
- JDBC 및 PreparedStatement를 이용한 Oracle DB 연동
- Session 기반 회원 인증 및 상태 관리
- BCrypt 기반 비밀번호 해시 처리
- Multipart 요청을 이용한 이미지 업로드
- GSAP 및 ScrollTrigger를 활용한 웹 애니메이션

---
