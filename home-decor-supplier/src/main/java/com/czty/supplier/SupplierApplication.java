package com.czty.supplier;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * 供应商服务启动类
 *
 * @author 常州泰宇
 */
@SpringBootApplication(scanBasePackages = {"com.czty.supplier", "com.czty.common", "com.czty.dao"})
@MapperScan("com.czty.dao.mapper")
public class SupplierApplication {

    public static void main(String[] args) {
        SpringApplication.run(SupplierApplication.class, args);
    }
}
