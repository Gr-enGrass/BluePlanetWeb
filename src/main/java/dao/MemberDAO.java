package dao;

import java.sql.*;
import dto.MemberDTO;

public class MemberDAO {

	private Connection getConnection() throws Exception {
	    return DBConnection.getConnection();									//DBConnection 클래스의 연결 메서드를 호출
	}

    // 회원가입
    public boolean insertMember(MemberDTO member) {

        String sql = 	"INSERT INTO MEMBER " +									//회원가입 정보 삽입 SQL문
        				"(USER_ID, PASSWORD_HASH, NICKNAME, PHONE) " +
    					"VALUES (?, ?, ?, ?)";

        try (																	//try-with-resource문 작업이 끝나면 연결과 SQL 객체를 자동으로 닫아줌
            Connection conn = getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql)
        ) {																		//?에 들어갈 부분	
            pstmt.setString(1, member.getUserId());								//1	아이디
            pstmt.setString(2, member.getPasswordHash());						//2	비밀번호 해시
            pstmt.setString(3, member.getNickname());							//3 닉네임
            pstmt.setString(4, member.getPhone());								//4 전화번호	

            int result = pstmt.executeUpdate();									//SQL문 실행 executeUpdate()반환 값 : SQL 실행으로 영향을 받은 행의 개수 반환

            return result > 0;													//반환 값이 1개 이상이면 TRUE 반환

        } catch (SQLException e) {												//예외 처리
            e.printStackTrace();
            return false;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // 아이디 중복 확인
    public boolean isUserIdDuplicate(String userId) {

        String sql =	"SELECT COUNT(*) FROM MEMBER WHERE USER_ID = ?";		//중복정보 확인용 SQL문

        try (																	//try-with-resource문 작업이 끝나면 연결과 SQL 객체를 자동으로 닫아줌
            Connection conn = getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql)
        ) {																		
            pstmt.setString(1, userId);											//?에 들어 갈 조회 할 아이디
            try (ResultSet rs = pstmt.executeQuery()) {							//SQL문 실행 후 ResultSet에 반환 1 이상이면 중복
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        } catch (Exception e) {													//예외 처리
            e.printStackTrace();
        }
        return false;
    }

    // 아이디로 회원 조회
    public MemberDTO getMemberByUserId(String userId) {
        String sql = "SELECT * FROM MEMBER WHERE USER_ID = ?";					//아이디로 회원 조회하는 SQL문

        try (																	//try-with-resource문 작업이 끝나면 연결과 SQL 객체를 자동으로 닫아줌	
            Connection conn = getConnection();									
            PreparedStatement pstmt = conn.prepareStatement(sql)
        ) {
            pstmt.setString(1, userId);											//?에 들어갈 조회 할 아이디
            try (ResultSet rs = pstmt.executeQuery()) {							//SQL문 실행 후 ResultSet에 반환	
                if (rs.next()) {
                    MemberDTO member = new MemberDTO();							//MemberDTO 객체 생성
                    
                    member.setMemberId(rs.getInt("MEMBER_ID"));					//유저 번호
                    member.setUserId(rs.getString("USER_ID"));					//유저 아이디
                    member.setPasswordHash(rs.getString("PASSWORD_HASH"));		//유저 비밀번호(암호화)
                    member.setNickname(rs.getString("NICKNAME"));				//유저 닉네임
                    member.setPhone(rs.getString("PHONE"));						//유저 전화번호
                    member.setCreatedAt(rs.getTimestamp("CREATED_AT"));			//회원가입 일자

                    return member;
                }
            }

        } catch (Exception e) {													//예외 처리
            e.printStackTrace();
        }

        return null;
    } 
}
