package com.czty.admin;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * 后台管理服务启动类
 *
 * @author 常州泰宇
 */
@SpringBootApplication(scanBasePackages = {"com.czty.admin", "com.czty.common", "com.czty.dao"})
@MapperScan("com.czty.dao.mapper")
public class AdminApplication {

    public static void main(String[] args) {
        SpringApplication.run(AdminApplication.class, args);
    }
}
