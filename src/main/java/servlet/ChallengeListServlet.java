package servlet;

import dao.ChallengeDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;
import java.util.Map;

@WebServlet("/challengeList")													//WebServlet 어노테이션 Servlet에 접근할 URL 주소를 지정함 ex) http://localhost:8080/SaveOcean/challengeList
public class ChallengeListServlet extends HttpServlet {							//HttpServlet(Tomcat에서 제공하는 Servlet API)을 상속 받아 웹 요청 처리	

    private static final long serialVersionUID = 1L;							//경고 방지용 (객체를 바이트 데이터로 변환하는 식별값)	

    @Override
    protected void doGet(														//사용자가 GET 방식으로 요청했을 때 실행되는 메서드(HttpServlet 내장 메서드 재정의)
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");									//요청으로 전달되는 한글 데이터가 UTF-8 방식으로 처리되도록 설정	

        try {

            ChallengeDAO dao = new ChallengeDAO();								//ChallengeDAO객체 생성

            List<Map<String, Object>> postList =								//맵 리스트 생성
                dao.getPostList();												//ChallengeDAO의 getPosrList() (게시글 조회)

            request.setAttribute("postList", postList);							//request에 "postList"(이름) 에 postList(값)을 저장

            request.getRequestDispatcher("/challenge.jsp")						//challenge.jsp에 전달
                   .forward(request, response);									//request, response를 전달

        } catch (Exception e) {													//예외 처리

            e.printStackTrace();

            throw new ServletException("게시글을 불러오는 중 오류가 발생했습니다.", e);
        }
    }
}
