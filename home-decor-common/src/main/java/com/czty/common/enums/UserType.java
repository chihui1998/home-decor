package com.czty.common.enums;

import lombok.Getter;

/**
 * 用户类型枚举
 *
 * @author 常州泰宇
 */
@Getter
public enum UserType {

    /**
     * C端用户
     */
    CLIENT("CLIENT", "C端用户"),

    /**
     * 供应商
     */
    SUPPLIER("SUPPLIER", "供应商"),

    /**
     * 管理员
     */
    ADMIN("ADMIN", "管理员"),

    /**
     * 设计师
     */
    DESIGNER("DESIGNER", "设计师");

    private final String code;
    private final String desc;

    UserType(String code, String desc) {
        this.code = code;
        this.desc = desc;
    }

    /**
     * 根据code获取枚举
     */
    public static UserType getByCode(String code) {
        for (UserType type : values()) {
            if (type.getCode().equals(code)) {
                return type;
            }
        }
        return null;
    }
}
