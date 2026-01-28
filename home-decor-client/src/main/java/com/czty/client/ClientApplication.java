package com.czty.client;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * C端服务启动类
 *
 * @author 常州泰宇
 */
@SpringBootApplication(scanBasePackages = {"com.czty.client", "com.czty.common", "com.czty.dao"})
@MapperScan("com.czty.dao.mapper")
public class ClientApplication {

    public static void main(String[] args) {
        SpringApplication.run(ClientApplication.class, args);
    }
}
