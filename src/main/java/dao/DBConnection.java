package dao;

import java.sql.*;
import java.io.InputStream;
import java.util.Properties;

public class DBConnection {

    private static Properties properties = new Properties();				//properties 객체 생성

    // DB 접속 설정 파일 읽기
    static {																//DBConnection 클래스가 처음 사용될 때 한 번 실행됨
        try (																//try-with-resources문 파일을 다 읽으면 InputStream을 자동으로 닫아줌
            InputStream input = DBConnection.class.getClassLoader()			//클래스 로더 호출
            .getResourceAsStream("db.properties")							//클래스 경로에서 db.properties 파일을 찾아 읽어오기
        ) {
            if (input == null) {											//실패
                throw new RuntimeException(
                    "db.properties 파일을 찾을 수 없습니다."
                );
            }

            properties.load(input);											//성공 (파일에 저장된 DB 접속 정보를 Properties 객체에 불러오기)

        } catch (Exception e) {												//파일 읽는 과정 중 오류 발생
            throw new RuntimeException(
                "DB 설정 파일을 읽는 중 오류가 발생했습니다.", e
            );
        }
    }

    // Oracle DB 연결
    public static Connection getConnection() throws Exception {				//DB 연결을 수행하는 메서드

        Class.forName("oracle.jdbc.OracleDriver");							//Oracle JDBC 드라이버를 로딩

        String url = properties.getProperty("db.url");						//DB 접속 주소 가져오기
        String username = properties.getProperty("db.username");			//DB 사용자 이름 가져오기
        String password = properties.getProperty("db.password");			//DB 비밀번호 가져오기

        return DriverManager.getConnection(url, username, password);		//실제 Oracle DB 연결 생성
    }
}
