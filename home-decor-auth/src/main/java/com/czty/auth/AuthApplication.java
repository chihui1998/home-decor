package com.czty.auth;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * 认证服务启动类
 *
 * @author 常州泰宇
 */
@SpringBootApplication(scanBasePackages = {"com.czty.auth", "com.czty.common", "com.czty.dao"})
@MapperScan("com.czty.dao.mapper")
public class AuthApplication {

    public static void main(String[] args) {
        SpringApplication.run(AuthApplication.class, args);
    }
}
