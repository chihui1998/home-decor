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
 * 供应商扩展表
 *
 * @author 常州泰宇
 */
@Data
@TableName("user_supplier")
public class UserSupplier implements Serializable {

    private static final long serialVersionUID = 1L;

    /**
     * 用户ID
     */
    @TableId(value = "user_id", type = IdType.INPUT)
    private Long userId;

    /**
     * 公司名称
     */
    private String companyName;

    /**
     * 公司联系人
     */
    private String contactPerson;

    /**
     * 公司联系电话
     */
    private String contactPhone;

    /**
     * 公司地址
     */
    private String address;

    /**
     * 公寓/套房/楼层
     */
    private String apartment;

    /**
     * 城市
     */
    private String city;

    /**
     * 州/省
     */
    private String province;

    /**
     * 邮编
     */
    private String postalCode;

    /**
     * 国家
     */
    private String country;

    /**
     * 自我介绍
     */
    private String introduction;

    /**
     * 营业执照号
     */
    private String businessLicense;

    /**
     * 法人
     */
    private String legalPerson;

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
