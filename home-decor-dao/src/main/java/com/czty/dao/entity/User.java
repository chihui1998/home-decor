package com.czty.dao.entity;

import com.baomidou.mybatisplus.annotation.FieldFill;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;
import java.time.LocalDateTime;

/**
 * 用户主表
 *
 * @author 常州泰宇
 */
@Data
@TableName("user")
public class User implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 用户ID
     */
    @TableId(type = IdType.AUTO)
    private Long id;

    /**
     * 邮箱（登录账号）
     */
    private String email;

    /**
     * 密码
     */
    private String password;

    /**
     * 手机号（选填）
     */
    private String phone;

    /**
     * 状态：0禁用 1正常
     */
    private Integer status;

    /**
     * 头像
     */
    private String avatar;

    /**
     * 是否游客：0正式用户 1游客
     */
    private Integer isGuest;

    /**
     * 设备指纹（游客标识）
     */
    private String deviceId;

    /**
     * 最后活跃时间
     */
    private LocalDateTime lastActiveTime;

    /**
     * 转正时间
     */
    private LocalDateTime convertedTime;

    /**
     * 创建时间
     */
    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    /**
     * 更新时间
     */
    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;
}
