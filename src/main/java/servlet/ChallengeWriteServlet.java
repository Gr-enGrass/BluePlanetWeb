package servlet;

import dao.ChallengeDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import java.io.File;
import java.io.IOException;
import java.util.UUID;

@WebServlet("/challengeWrite")													//WebServlet 어노테이션 현재 Servlet에 접근할 URL 주소를 지정함
@MultipartConfig(																//파일 업로드 설정	
    fileSizeThreshold = 1024 * 1024,
    maxFileSize = 10 * 1024 * 1024,
    maxRequestSize = 15 * 1024 * 1024
)
public class ChallengeWriteServlet extends HttpServlet {	

    private static final long serialVersionUID = 1L;							//경고 방지용 (객체를 바이트 데이터로 변환하는 식별값)	

    @Override
    protected void doPost(														//사용자가 POST 방식으로 요청했을 때 실행되는 메서드(HttpServlet 내장 메서드 재정의)
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");									//요청으로 전달되는 한글 데이터가 UTF-8 방식으로 처리되도록 설정	

        String cp = request.getContextPath();									//  /SaveOcean

        // 로그인 확인
        Integer memberId = (Integer) request.getSession().getAttribute("memberId");		//세션에 저장된 memberId 값을 가져와 Integer로 변환

        if (memberId == null) {													//로그인 상태가 아니면
            response.sendRedirect(cp + "/login.jsp");							//로그인화면으로 이동
            return;
        }

        String title = request.getParameter("title");							//제목 가져오기
        String content = request.getParameter("content");						//내용 가져오기

        if (title == null || title.trim().isEmpty()								//제목이나 내용이 비어 있는지 검사
                || content == null || content.trim().isEmpty()) {

            request.setAttribute("error", "제목과 내용을 입력해 주세요.");			//현재 요청 객체에 오류 메시지를 저장	
            request.getRequestDispatcher("/challengeWrite.jsp")					//현재 요청과 응답을 그대로 유지하면서 challengeWrite.jsp로 전달
                   .forward(request, response);
            return;
        }

        Part imagePart = request.getPart("image");								//이미지 가져오기

        if (imagePart == null || imagePart.getSize() == 0) {					//이미지를 선택하지 않았거나 크기가 0인경우
            request.setAttribute("error", "인증사진을 선택해 주세요.");
            request.getRequestDispatcher("/challengeWrite.jsp")					//challengeWrite.jsp로 전달
                   .forward(request, response);
            return;
        }

       
        String contentType = imagePart.getContentType();						// 이미지 타입 확인			

        if (contentType == null ||												//jpeg,png,gif,webp만 허용				
            !(contentType.equals("image/jpeg")
              || contentType.equals("image/png")
              || contentType.equals("image/gif")
              || contentType.equals("image/webp"))) {

            request.setAttribute("error", "JPG, PNG, GIF, WEBP 이미지만 업로드할 수 있습니다.");
            request.getRequestDispatcher("/challengeWrite.jsp")					//challengeWrite.jsp로 전달
                   .forward(request, response);
            return;
        }

        // 확장자 추출
        String submittedFileName = imagePart.getSubmittedFileName();			//파일 이름

        String extension = "";

        if (submittedFileName != null &&										//파일이름이 null이 아니고 .이 있으면
            submittedFileName.lastIndexOf(".") >= 0) {

            extension = submittedFileName.substring(							//.을 기준으로 확장자자르고 소문자로 변환
                submittedFileName.lastIndexOf(".")
            ).toLowerCase();
        }

        // 프로젝트 내부 uploads 폴더 경로 가져오기
        String uploadPath = getServletContext().getRealPath("/uploads");		//ServletContext에게서 가상경로의 실제 위치를 가져와 저장


        // uploads 폴더 확인 및 생성
        if (uploadPath == null) {
            throw new ServletException("이미지 저장 경로를 찾을 수 없습니다.");
        }

        File uploadDir = new File(uploadPath);									//해당 경로를 나타내는 File 객체 생성

        if (!uploadDir.exists()) {												//uploadDir이 없으면 생성
            uploadDir.mkdirs();
        }

        // 파일명 중복 방지
        String savedName = UUID.randomUUID().toString() + extension;			//UUID로 파일 중복 방지	

        File savedFile = new File(uploadDir, savedName);						//저장할 폴더와 파일명을 합쳐서 최종 저장 경로(File 객체) 설정


        // 서버에 이미지 저장
        imagePart.write(savedFile.getAbsolutePath());							//파일 생성

        // DB에는 웹 경로만 저장
        String imagePath = "/uploads/" + savedName;								//경로 저장

        // DB 등록
        ChallengeDAO dao = new ChallengeDAO();

        boolean result = dao.insertPost(										//DAO를 통해 게시글 DB에 등록
            memberId,
            title.trim(),
            content.trim(),
            imagePath
        );

        if (result) {															
            response.sendRedirect(cp + "/challengeList");						//성공시 게시글 목록으로 이동
        } else {
            // DB 저장 실패 시 업로드 파일 삭제
            if (savedFile.exists()) {
                savedFile.delete();
            }

            request.setAttribute("error", "게시글 등록에 실패했습니다.");
            request.getRequestDispatcher("/challengeWrite.jsp")					//challengeWrite.jsp로 전달	
                   .forward(request, response);
        }
    }
}
