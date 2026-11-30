
package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Timestamp;

import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class ChallengeDAO {

	private Connection getConnection() throws Exception {
	    return DBConnection.getConnection();									//DBConnection 클래스의 연결 메서드를 호출
	}

    // 게시글 등록
    public boolean insertPost(													
            int memberId,														//유저 번호
            String title,														//게시글 제목
            String content,														//게시글 내용
            String imagePath) {													//이미지 경로

        String sql =
            "INSERT INTO CHALLENGE_POST " +										//게시글 정보 삽입 SQL문
            "(MEMBER_ID, TITLE, CONTENT, IMAGE_PATH) " +
            "VALUES (?, ?, ?, ?)";

        try (
            Connection conn = getConnection();									//try-with-resource문 작업이 끝나면 연결과 SQL 객체를 자동으로 닫아줌
            PreparedStatement pstmt = conn.prepareStatement(sql)
        ) {

            pstmt.setInt(1, memberId);											//유저 번호
            pstmt.setString(2, title);											//게시글 제목
            pstmt.setString(3, content);										//게시글 내용
            pstmt.setString(4, imagePath);										//이미지 경로

            return pstmt.executeUpdate() > 0;									//INSERT 성공시 TURE 반환	

        } catch (Exception e) {													//예외 처리
            e.printStackTrace();
            return false;
        }
    }

    // 게시글 전체 조회
    public List<Map<String, Object>> getPostList() {

        List<Map<String, Object>> postList = new ArrayList<>();					//맵 리스트 객체 생성

        String sql =															//게시글 조회 SQL문	
            "SELECT " +
            "P.POST_ID, " +
            "P.TITLE, " +
            "P.CONTENT, " +
            "P.IMAGE_PATH, " +
            "P.CREATED_AT, " +
            "M.NICKNAME " +
            "FROM CHALLENGE_POST P " +
            "JOIN MEMBER M " +
            "ON P.MEMBER_ID = M.MEMBER_ID " +
            "ORDER BY P.CREATED_AT DESC, P.POST_ID DESC";

        try (																	//try-with-resource문 작업이 끝나면 연결, SQL 객체와 ResultSet을 자동으로 닫아줌	
            Connection conn = getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql);
            ResultSet rs = pstmt.executeQuery()
        ) {

            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");	//날짜 형식 지정 ex)2026-11-29 15:30

            while (rs.next()) {													//조회 결과에 데이터가 남아 있는 동안 반복

                Map<String, Object> post = new LinkedHashMap<>();				//맵 객체 생성
                																//키와 밸류 저장
                post.put("postId", rs.getInt("POST_ID"));						//게시글 번호
                post.put("title", rs.getString("TITLE"));						//게시글 제목
                post.put("content", rs.getString("CONTENT"));					//게시글 내용
                post.put("imagePath", rs.getString("IMAGE_PATH"));				//이미지 경로
                post.put("nickname", rs.getString("NICKNAME"));					//우저 닉네임

                Timestamp createdAt = rs.getTimestamp("CREATED_AT");			//게시글 작성일, 시간

                post.put("createdAt", createdAt == null ? "" : sdf.format(createdAt));	//삼항 연산자 날짜가 null이면 빈 문자열 저장 아니면 지정한 형식의 날짜 저장

                postList.add(post);												//리스트에 추가
            }	

        } catch (Exception e) {													//예외 처리
            e.printStackTrace();
            throw new RuntimeException("게시글 조회 실패", e);
        }

        return postList;														//리스트 반환
    }
}
