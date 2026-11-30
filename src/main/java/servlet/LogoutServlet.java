package servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/logout")														//WebServlet 어노테이션 Servlet에 접근할 URL 주소를 지정함
public class LogoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;						//경고 방지용 (객체를 바이트 데이터로 변환하는 식별값)	

    @Override
    protected void doGet(HttpServletRequest request,						//사용자가 GET 방식으로 요청했을 때 실행되는 메서드
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);					//세션 가져오기		

        if (session != null) {												
            session.invalidate();											//세션이 존재 한다면 무효화
        }

        response.sendRedirect(request.getContextPath() + "/index.jsp");		//index.jsp(메인페이지)로 이동
    }
}
