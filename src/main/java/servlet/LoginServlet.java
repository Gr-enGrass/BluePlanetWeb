package servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.mindrot.jbcrypt.BCrypt;

import dao.MemberDAO;
import dto.MemberDTO;

@WebServlet("/login")																			//WebServlet 어노테이션 Servlet에 접근할 URL 주소를 지정함
public class LoginServlet extends HttpServlet {				
    private static final long serialVersionUID = 1L;											//경고 방지용 (객체를 바이트 데이터로 변환하는 식별값)	

    private MemberDAO memberDAO = new MemberDAO();												//MemberDAO 객체 생성

    @Override
    protected void doPost(HttpServletRequest request,											//사용자가 POST 방식으로 요청했을 때 실행되는 메서드
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");													//요청으로 전달되는 한글 데이터가 UTF-8 방식으로 처리되도록 설정		

        String userId = request.getParameter("userId");											//유저 아이디
        String password = request.getParameter("password");										//비밀번호		

        if (userId == null || password == null ||												//아이디나 비밀번호가 입력되지 않으면
            userId.trim().isEmpty() || password.isEmpty()) {

            request.setAttribute("error", "아이디와 비밀번호를 입력해 주세요.");
            request.getRequestDispatcher("/login.jsp").forward(request, response);				//login.jsp로 전송
            return;
        }

        try {
            MemberDTO member = memberDAO.getMemberByUserId(userId);								//아이디 조회

            // 아이디가 없거나 비밀번호가 틀린 경우
            if (member == null ||
                !BCrypt.checkpw(password, member.getPasswordHash())) {

                request.setAttribute("error", "아이디 또는 비밀번호가 올바르지 않습니다.");
                request.getRequestDispatcher("/login.jsp").forward(request, response);			//login.jsp로 전송	
                return;
            }

            // 로그인 성공: 세션 생성
            HttpSession session = request.getSession();											//세션 객체 가져오기									
            request.changeSessionId();															//세션 아이디 변경(보안)

            session.setAttribute("memberId", member.getMemberId());								//유저 번호 세션 저장
            session.setAttribute("loginId", member.getUserId());								//유저 아이디 세션 저장	
            session.setAttribute("nickname", member.getNickname());								//유저 닉네임 세션 저장

            response.sendRedirect(request.getContextPath() + "/index.jsp");						//index.jsp(메인페이지)로 이동

        } catch (Exception e) {																	//예외 처리
            e.printStackTrace();

            request.setAttribute("error", "로그인 중 오류가 발생했습니다.");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
    }
}
