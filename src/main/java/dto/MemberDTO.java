package dto;

import java.sql.Timestamp;

public class MemberDTO {

    private int memberId;				//유저 번호
    private String userId;				//유저 아이디
    private String passwordHash;		//유저 비밀번호(암호화)
    private String nickname;			//유저 닉네임
    private String phone;				//유저 전화번호
    private Timestamp createdAt;		//회원가입 일자

    // 기본 생성자
    public MemberDTO() {}

    // 회원가입용 생성자
    public MemberDTO(String userId, String passwordHash, String nickname, String phone) {
        this.userId = userId;
        this.passwordHash = passwordHash;
        this.nickname = nickname;
        this.phone = phone;
    }

    // 전체 생성자
    public MemberDTO(int memberId, String userId, String passwordHash, String nickname, String phone, Timestamp createdAt) {
        this.memberId = memberId;
        this.userId = userId;
        this.passwordHash = passwordHash;
        this.nickname = nickname;
        this.phone = phone;
        this.createdAt = createdAt;
    }
    //Getter, Setter 생성
    public int getMemberId() {
        return memberId;
    }

    public void setMemberId(int memberId) {
        this.memberId = memberId;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public String getPasswordHash() {
        return passwordHash;
    }

    public void setPasswordHash(String passwordHash) {
        this.passwordHash = passwordHash;
    }

    public String getNickname() {
        return nickname;
    }

    public void setNickname(String nickname) {
        this.nickname = nickname;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
}
