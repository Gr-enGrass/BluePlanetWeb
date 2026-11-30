package servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.mindrot.jbcrypt.BCrypt;

import dao.MemberDAO;
import dto.MemberDTO;

@WebServlet("/join")																			//WebServlet 어노테이션 Servlet에 접근할 URL 주소를 지정함
public class JoinServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;											//경고 방지용 (객체를 바이트 데이터로 변환하는 식별값)		

    private MemberDAO memberDAO = new MemberDAO();												//MemberDAO 객체 생성

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 			//사용자가 POST 방식으로 요청했을 때 실행되는 메서드
    											throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");													//요청으로 전달되는 한글 데이터가 UTF-8 방식으로 처리되도록 설정

        String userId = request.getParameter("userId");											//유저 아이디
        String password = request.getParameter("password");										//비밀번호
        String passwordConfirm = request.getParameter("passwordConfirm");						//비밀번호 확인
        String nickname = request.getParameter("nickname");										//유저 닉네임
        String phone = request.getParameter("phone");											//유저 전화번호

        // 필수 입력값 확인
        if (userId == null || password == null ||
            nickname == null || phone == null ||
            userId.trim().isEmpty() ||
            password.isEmpty() ||
            nickname.trim().isEmpty() ||
            phone.trim().isEmpty()) {

            request.setAttribute("error", "모든 항목을 입력해 주세요.");
            request.getRequestDispatcher("/join.jsp").forward(request, response);				//join.jsp로 전송
            return;
        }

        // 비밀번호 확인
        if (!password.equals(passwordConfirm)) {
            request.setAttribute("error", "비밀번호가 일치하지 않습니다.");
            request.getRequestDispatcher("/join.jsp").forward(request, response);				//join.jsp로 전송
            return;
        }

        // 아이디 중복 확인
        if (memberDAO.isUserIdDuplicate(userId)) {
            request.setAttribute("error", "이미 사용 중인 아이디입니다.");
            request.getRequestDispatcher("/join.jsp").forward(request, response);				//join.jsp로 전송
            return;
        }

        try {
            // 비밀번호 BCrypt 해시 처리
            String passwordHash = BCrypt.hashpw(password,BCrypt.gensalt(12));					//원본 비밀번호를 해시로 저장

            // 회원 정보 저장
            MemberDTO member = new MemberDTO();
            member.setUserId(userId);															//유저 아이디
            member.setPasswordHash(passwordHash);												//비밀번호(해시)
            member.setNickname(nickname);														//유저 닉네임	
            member.setPhone(phone);																//유저 전화번호

            boolean result = memberDAO.insertMember(member);									//DB에 유저 삽입

            if (result) {																		
                response.sendRedirect(request.getContextPath() + "/login.jsp");					//성공시 로그인화면으로
            } else {
                request.setAttribute("error", "회원가입에 실패했습니다.");
                request.getRequestDispatcher("/join.jsp").forward(request, response);			//join.jsp로 전송
            }

        } catch (Exception e) {																	//예외 처리
            e.printStackTrace();

            request.setAttribute("error", "회원가입 중 오류가 발생했습니다.");
            request.getRequestDispatcher("/join.jsp").forward(request, response);
        }
    }
}
