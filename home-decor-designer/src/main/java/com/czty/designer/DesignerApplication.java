package com.czty.designer;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * 设计师服务启动类
 *
 * @author 常州泰宇
 */
@SpringBootApplication(scanBasePackages = {"com.czty.designer", "com.czty.common", "com.czty.dao"})
@MapperScan("com.czty.dao.mapper")
public class DesignerApplication {

    public static void main(String[] args) {
        SpringApplication.run(DesignerApplication.class, args);
    }
}
