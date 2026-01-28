package com.czty.dao.entity;

import com.baomidou.mybatisplus.annotation.FieldFill;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;
import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 设计师扩展表
 *
 * @author 常州泰宇
 */
@Data
@TableName("user_designer")
public class UserDesigner implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 用户ID
     */
    @TableId(value = "user_id", type = IdType.INPUT)
    private Long userId;

    /**
     * 设计师性质：COMPANY-公司 PERSONAL-个人 STUDIO-工作室
     */
    private String designerType;

    /**
     * 设计师/公司名称
     */
    private String designerName;

    /**
     * 真实姓名
     */
    private String realName;

    /**
     * 身份证号
     */
    private String idCard;

    /**
     * 从业年限
     */
    private Integer workYears;

    /**
     * 资质证书
     */
    private String certification;

    /**
     * 作品集（JSON数组）
     */
    private String portfolio;

    /**
     * 评分
     */
    private BigDecimal rating;

    /**
     * 接单数
     */
    private Integer orderCount;

    /**
     * 审核状态：0待审核 1已通过 2已拒绝
     */
    private Integer auditStatus;

    /**
     * 审核时间
     */
    private LocalDateTime auditTime;

    /**
     * 审核备注
     */
    private String auditRemark;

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
